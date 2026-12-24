//! E-Graph-Optimierungspass.
//!
//! Für jeden Basic Block:
//! 1. Lift Block-Instruktionen in E-Graph (VRegs → EClasses).
//! 2. Wende alle Rewrites aus `ir::rewrites::catalog()` an, bis Fixpunkt
//!    oder Node-Budget.
//! 3. Extrahiere min-cost Terme pro ursprünglicher Def-Klasse.
//! 4. Schreibe Block mit optimierten Instruktionen zurück.
//!
//! Vereinfachungen T2:
//! - Nur `BinOp`, `Const`, `Copy` kommen ins E-Graph; Calls bleiben
//!   unverändert in Programm-Ordnung.
//! - Reorderung erhält Reihenfolge der *Barrier*-Instruktionen (Calls).

use std::collections::HashMap;

use anyhow::Result;

use crate::ast::BinOp;
use crate::ir::egraph::{EGraph, ENode, Pattern, Term};
use crate::ir::rewrites::catalog;
use crate::ir::{Instr, Module, VReg};
use crate::passes::Pass;

#[derive(Default)]
pub struct EgraphOpt {
    pub max_iters: u32,
    pub max_nodes: u32,
}

impl EgraphOpt {
    pub fn new() -> Self { Self { max_iters: 8, max_nodes: 10_000 } }
}

impl Pass for EgraphOpt {
    fn name(&self) -> &'static str { "egraph-opt" }
    fn run(&mut self, m: &mut Module) -> Result<()> {
        if self.max_iters == 0 { self.max_iters = 8; }
        if self.max_nodes == 0 { self.max_nodes = 10_000; }
        let rewrites = catalog();
        for f in &mut m.functions {
            let next_vreg = &mut f.next_vreg;
            for b in &mut f.blocks {
                let (new_instrs, new_next) = optimize_block(&b.instrs, *next_vreg, &rewrites, self.max_iters);
                b.instrs = new_instrs;
                *next_vreg = new_next;
            }
        }
        Ok(())
    }
}

fn optimize_block(
    instrs: &[Instr],
    mut next_vreg: u32,
    rewrites: &[crate::ir::rewrites::Rewrite],
    max_iters: u32,
) -> (Vec<Instr>, u32) {
    // Teile Block an Call-Grenzen: jedes Segment wird eigenständig optimiert.
    let mut out = Vec::new();
    let mut seg_start = 0usize;
    for (i, ins) in instrs.iter().enumerate() {
        if matches!(ins, Instr::Call { .. }) {
            let opt = optimize_segment(&instrs[seg_start..i], &mut next_vreg, rewrites, max_iters);
            out.extend(opt);
            out.push(ins.clone());
            seg_start = i + 1;
        }
    }
    let opt = optimize_segment(&instrs[seg_start..], &mut next_vreg, rewrites, max_iters);
    out.extend(opt);
    (out, next_vreg)
}

fn optimize_segment(
    segment: &[Instr],
    next_vreg: &mut u32,
    rewrites: &[crate::ir::rewrites::Rewrite],
    max_iters: u32,
) -> Vec<Instr> {
    if segment.is_empty() { return vec![]; }
    let mut g = EGraph::new();
    let mut vreg_to_class: HashMap<VReg, u32> = HashMap::new();
    let mut live_defs: Vec<VReg> = Vec::new();

    // Externe Uses: VRegs, die in diesem Segment benutzt werden, aber nicht
    // hier definiert — werden als abstrakte Vars ins E-Graph gelegt.
    let defs_here: std::collections::HashSet<VReg> =
        segment.iter().filter_map(|i| i.def()).collect();

    fn class_for(g: &mut EGraph, map: &mut HashMap<VReg, u32>, v: VReg) -> u32 {
        if let Some(c) = map.get(&v) { return *c; }
        let c = g.add(ENode::Var(format!("ext_{}", v.0)));
        map.insert(v, c);
        c
    }

    for ins in segment {
        match ins {
            Instr::Const { dst, value } => {
                let c = g.add(ENode::Const(*value));
                vreg_to_class.insert(*dst, c);
                live_defs.push(*dst);
            }
            Instr::Copy { dst, src } => {
                let sc = if let Some(c) = vreg_to_class.get(src).copied() { c }
                         else { class_for(&mut g, &mut vreg_to_class, *src) };
                vreg_to_class.insert(*dst, sc);
                live_defs.push(*dst);
            }
            Instr::BinOp { op, dst, a, b } => {
                let ac = if let Some(c) = vreg_to_class.get(a).copied() { c }
                         else { class_for(&mut g, &mut vreg_to_class, *a) };
                let bc = if let Some(c) = vreg_to_class.get(b).copied() { c }
                         else { class_for(&mut g, &mut vreg_to_class, *b) };
                let c = g.add(ENode::BinOp(*op, ac, bc));
                vreg_to_class.insert(*dst, c);
                live_defs.push(*dst);
            }
            Instr::Call { .. } => unreachable!("segment splits before call"),
        }
    }
    let _ = defs_here;

    // Saturiere.
    for _ in 0..max_iters {
        let mut any = 0usize;
        for rw in rewrites { any += rw.apply(&mut g); }
        if any == 0 { break; }
    }

    // Extrahiere pro live-def.
    let cost = |n: &ENode| -> u32 {
        match n {
            ENode::Const(_) | ENode::Var(_) => 0,
            ENode::BinOp(op, _, _) => match op {
                BinOp::Shl | BinOp::Shr | BinOp::And | BinOp::Or | BinOp::Xor => 1,
                BinOp::Add | BinOp::Sub => 1,
                BinOp::Mul => 3,
                BinOp::Div => 10,
                _ => 2,
            },
        }
    };

    let mut new_instrs: Vec<Instr> = Vec::new();
    let mut class_to_vreg: HashMap<u32, VReg> = HashMap::new();

    // Abbilde ext_-Vars auf ihre Original-VReg.
    for (v, c) in &vreg_to_class {
        if !defs_here.contains(v) {
            class_to_vreg.insert(g.find(*c), *v);
        }
    }

    for v in &live_defs {
        let root = *vreg_to_class.get(v).unwrap();
        let term = g.extract(root, cost);
        let final_vreg = materialize_term(&term, &mut class_to_vreg, &mut new_instrs, next_vreg, &mut g);
        // Falls ein Rewrite auf den gleichen VReg wie v projiziert
        // (z. B. R-ADD-ZERO: x+0 → x), fügen wir einen Copy ein.
        if final_vreg != *v {
            new_instrs.push(Instr::Copy { dst: *v, src: final_vreg });
        }
    }

    new_instrs
}

fn materialize_term(
    t: &Term,
    class_to_vreg: &mut HashMap<u32, VReg>,
    out: &mut Vec<Instr>,
    next_vreg: &mut u32,
    g: &mut EGraph,
) -> VReg {
    match t {
        Term::Const(v) => {
            let class = g.add(ENode::Const(*v));
            if let Some(vr) = class_to_vreg.get(&g.find(class)) { return *vr; }
            let vr = VReg(*next_vreg); *next_vreg += 1;
            out.push(Instr::Const { dst: vr, value: *v });
            class_to_vreg.insert(g.find(class), vr);
            vr
        }
        Term::Var(s) => {
            // ext_ Form: parse index.
            if let Some(num) = s.strip_prefix("ext_") {
                let idx: u32 = num.parse().unwrap_or(0);
                return VReg(idx);
            }
            // Fallback: neuer vreg (sollte nie passieren bei korrektem Lift).
            let vr = VReg(*next_vreg); *next_vreg += 1;
            vr
        }
        Term::BinOp(op, a, b) => {
            let class_a = pattern_class_of(a, g);
            let class_b = pattern_class_of(b, g);
            let node = ENode::BinOp(*op, class_a, class_b);
            let class = g.add(node.clone());
            if let Some(vr) = class_to_vreg.get(&g.find(class)) { return *vr; }
            let vr_a = materialize_term(a, class_to_vreg, out, next_vreg, g);
            let vr_b = materialize_term(b, class_to_vreg, out, next_vreg, g);
            let dst = VReg(*next_vreg); *next_vreg += 1;
            out.push(Instr::BinOp { op: *op, dst, a: vr_a, b: vr_b });
            class_to_vreg.insert(g.find(class), dst);
            dst
        }
    }
}

fn pattern_class_of(t: &Term, g: &mut EGraph) -> u32 {
    match t {
        Term::Const(v) => g.add(ENode::Const(*v)),
        Term::Var(s) => g.add(ENode::Var(s.clone())),
        Term::BinOp(op, a, b) => {
            let ac = pattern_class_of(a, g);
            let bc = pattern_class_of(b, g);
            g.add(ENode::BinOp(*op, ac, bc))
        }
    }
}

// Unused helper symbols (kept to keep module tidy)
#[allow(dead_code)]
fn _unused(_p: Pattern) {}
