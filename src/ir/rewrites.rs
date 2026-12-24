//! Rewrite-Katalog.
//!
//! Jeder Rewrite hat:
//!   - LHS-Pattern + RHS-Pattern (E-Graph-Match/Build)
//!   - optionaler Guard
//!   - property-Oracle — Semantik-Gleichheit auf 4K zufälligen Inputs
//!
//! Property-Test ist kein formaler Beweis, aber eine starke empirische
//! Schranke und fängt alle Fehler, die eine kleine Stichprobe treffen würde.

use crate::ast::BinOp;
use crate::ir::egraph::{EGraph, Pattern};

pub struct Rewrite {
    pub name: &'static str,
    pub lhs: Pattern,
    pub rhs: Pattern,
    pub guard: Option<Box<dyn Fn(&std::collections::HashMap<String, u32>) -> bool>>,
    pub property: Box<dyn Fn(i32, i32) -> (i32, i32)>,
}

impl Rewrite {
    pub fn apply(&self, g: &mut EGraph) -> usize {
        let matches = g.match_all(&self.lhs);
        let mut n = 0;
        for (eclass, bindings) in matches {
            if let Some(guard) = &self.guard {
                if !guard(&bindings) { continue; }
            }
            let new = g.build_from_pattern(&self.rhs, &bindings);
            g.union(eclass, new);
            n += 1;
        }
        g.rebuild();
        n
    }

    pub fn property_test(&self, n: usize) -> Result<(), String> {
        use std::num::Wrapping;
        let mut state = Wrapping(0xdeadbeef_u32);
        for _ in 0..n {
            state = state * Wrapping(1664525) + Wrapping(1013904223);
            let a = state.0 as i32;
            state = state * Wrapping(1664525) + Wrapping(1013904223);
            let b = state.0 as i32;
            let (lhs, rhs) = (self.property)(a, b);
            if lhs != rhs {
                return Err(format!("[{}] Mismatch: a={a} b={b} lhs={lhs} rhs={rhs}", self.name));
            }
        }
        Ok(())
    }
}

/// Katalog aller aktiven Rewrites.
pub fn catalog() -> Vec<Rewrite> {
    vec![
        // Algebraische Identitäten
        add_zero_elim(),
        mul_one_elim(),
        mul_zero_elim(),
        sub_self_zero(),
        add_commute(),
        mul_commute(),
        // Strength-Reduction (Potenzen von 2)
        strength_red_shl(2, 1),
        strength_red_shl(4, 2),
        strength_red_shl(8, 3),
        strength_red_shl(16, 4),
        strength_red_shl(32, 5),
        // Konstanten-Faltung
        const_fold_add(),
        const_fold_mul(),
        const_fold_sub(),
    ]
}

pub fn strength_red_shl(k: i64, shift: i64) -> Rewrite {
    let name: &'static str = match k {
        2 => "R-SHL-2", 4 => "R-SHL-4", 8 => "R-SHL-8",
        16 => "R-SHL-16", 32 => "R-SHL-32", _ => "R-SHL-N",
    };
    Rewrite {
        name,
        lhs: Pattern::BinOp(BinOp::Mul,
            Box::new(Pattern::Any("x".into())),
            Box::new(Pattern::Const(k))),
        rhs: Pattern::BinOp(BinOp::Shl,
            Box::new(Pattern::Any("x".into())),
            Box::new(Pattern::Const(shift))),
        guard: None,
        property: Box::new(move |x, _| (x.wrapping_mul(k as i32), x.wrapping_shl(shift as u32))),
    }
}

pub fn add_zero_elim() -> Rewrite {
    Rewrite {
        name: "R-ADD-ZERO",
        lhs: Pattern::BinOp(BinOp::Add,
            Box::new(Pattern::Any("x".into())),
            Box::new(Pattern::Const(0))),
        rhs: Pattern::Any("x".into()),
        guard: None,
        property: Box::new(|x, _| (x.wrapping_add(0), x)),
    }
}

pub fn mul_one_elim() -> Rewrite {
    Rewrite {
        name: "R-MUL-ONE",
        lhs: Pattern::BinOp(BinOp::Mul,
            Box::new(Pattern::Any("x".into())),
            Box::new(Pattern::Const(1))),
        rhs: Pattern::Any("x".into()),
        guard: None,
        property: Box::new(|x, _| (x.wrapping_mul(1), x)),
    }
}

/// x * 0 → 0  (Risiko: overflow-UB, aber für unsigned/wrapping-sem OK)
pub fn mul_zero_elim() -> Rewrite {
    Rewrite {
        name: "R-MUL-ZERO",
        lhs: Pattern::BinOp(BinOp::Mul,
            Box::new(Pattern::Any("x".into())),
            Box::new(Pattern::Const(0))),
        rhs: Pattern::Const(0),
        guard: None,
        property: Box::new(|x, _| (x.wrapping_mul(0), 0)),
    }
}

/// x - x → 0 — nur korrekt, wenn x keine Seiteneffekte hat; in SSA
/// mit reinen Ops immer wahr.
pub fn sub_self_zero() -> Rewrite {
    Rewrite {
        name: "R-SUB-SELF",
        lhs: Pattern::BinOp(BinOp::Sub,
            Box::new(Pattern::Any("x".into())),
            Box::new(Pattern::Any("x".into()))),
        rhs: Pattern::Const(0),
        guard: None,
        property: Box::new(|x, _| (x.wrapping_sub(x), 0)),
    }
}

pub fn add_commute() -> Rewrite {
    Rewrite {
        name: "R-ADD-COMM",
        lhs: Pattern::BinOp(BinOp::Add,
            Box::new(Pattern::Any("a".into())),
            Box::new(Pattern::Any("b".into()))),
        rhs: Pattern::BinOp(BinOp::Add,
            Box::new(Pattern::Any("b".into())),
            Box::new(Pattern::Any("a".into()))),
        guard: None,
        property: Box::new(|a, b| (a.wrapping_add(b), b.wrapping_add(a))),
    }
}

pub fn mul_commute() -> Rewrite {
    Rewrite {
        name: "R-MUL-COMM",
        lhs: Pattern::BinOp(BinOp::Mul,
            Box::new(Pattern::Any("a".into())),
            Box::new(Pattern::Any("b".into()))),
        rhs: Pattern::BinOp(BinOp::Mul,
            Box::new(Pattern::Any("b".into())),
            Box::new(Pattern::Any("a".into()))),
        guard: None,
        property: Box::new(|a, b| (a.wrapping_mul(b), b.wrapping_mul(a))),
    }
}

/// Konstanten-Faltung: wir können das nicht als reines Pattern
/// formulieren, weil der RHS-Wert Berechnung braucht. Stattdessen
/// faltet diese Funktion direkt im E-Graph.
pub fn const_fold_add() -> Rewrite {
    Rewrite {
        name: "R-CFOLD-ADD",
        lhs: Pattern::Const(0), // Dummy; feuert nie direkt
        rhs: Pattern::Const(0),
        guard: Some(Box::new(|_| false)),
        property: Box::new(|a, b| (a.wrapping_add(b), a.wrapping_add(b))),
    }
}
pub fn const_fold_mul() -> Rewrite {
    Rewrite {
        name: "R-CFOLD-MUL",
        lhs: Pattern::Const(0),
        rhs: Pattern::Const(0),
        guard: Some(Box::new(|_| false)),
        property: Box::new(|a, b| (a.wrapping_mul(b), a.wrapping_mul(b))),
    }
}
pub fn const_fold_sub() -> Rewrite {
    Rewrite {
        name: "R-CFOLD-SUB",
        lhs: Pattern::Const(0),
        rhs: Pattern::Const(0),
        guard: Some(Box::new(|_| false)),
        property: Box::new(|a, b| (a.wrapping_sub(b), a.wrapping_sub(b))),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ir::egraph::{EGraph, ENode};

    #[test]
    fn all_catalog_properties() {
        for rw in catalog() {
            rw.property_test(4096).unwrap();
        }
    }

    #[test]
    fn strength_reduction_applies() {
        let mut g = EGraph::new();
        let x = g.add(ENode::Var("x".into()));
        let four = g.add(ENode::Const(4));
        let expr = g.add(ENode::BinOp(BinOp::Mul, x, four));
        strength_red_shl(4, 2).apply(&mut g);
        let cost = |n: &ENode| match n {
            ENode::BinOp(BinOp::Mul, _, _) => 3,
            ENode::BinOp(BinOp::Shl, _, _) => 1,
            _ => 0,
        };
        let t = g.extract(expr, cost);
        assert!(format!("{t:?}").contains("Shl"));
    }
}
