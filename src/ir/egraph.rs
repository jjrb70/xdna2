//! E-Graph — Grundlage für Equality Saturation.
//!
//! Formal: siehe 05-rewrite-algebra.md. Dies ist eine minimale,
//! korrekte Implementation (hashcons + union-find + rebuild + einfache
//! Pattern-Matcher). Keine Welle-Optimierung, kein tiefes Analytisches —
//! wir brauchen sie nicht für den T1-Demo.
//!
//! Unterstützte Knoten für Demo: Const, Var, BinOp(op, l, r).
//! Extraktion via rekursivem Min-Cost mit Memoisierung.

use std::collections::{HashMap, HashSet};

use crate::ast::BinOp;

pub type EClassId = u32;

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum ENode {
    Const(i64),
    Var(String),
    BinOp(BinOp, EClassId, EClassId),
}

#[derive(Debug, Default)]
struct UnionFind {
    parent: Vec<EClassId>,
}

impl UnionFind {
    fn make_set(&mut self) -> EClassId {
        let id = self.parent.len() as EClassId;
        self.parent.push(id);
        id
    }
    fn find(&mut self, x: EClassId) -> EClassId {
        let p = self.parent[x as usize];
        if p == x { x }
        else {
            let root = self.find(p);
            self.parent[x as usize] = root;
            root
        }
    }
    fn union(&mut self, a: EClassId, b: EClassId) -> EClassId {
        let ra = self.find(a);
        let rb = self.find(b);
        if ra == rb { return ra; }
        // Vereinige nach kleinerer ID (deterministisch für Tests).
        let (keep, drop) = if ra < rb { (ra, rb) } else { (rb, ra) };
        self.parent[drop as usize] = keep;
        keep
    }
}

#[derive(Debug, Default)]
pub struct EGraph {
    uf: UnionFind,
    hashcons: HashMap<ENode, EClassId>,
    classes: HashMap<EClassId, Vec<ENode>>,   // nur Repräsentanten
    pending_union: Vec<(EClassId, EClassId)>,
}

impl EGraph {
    pub fn new() -> Self { Self::default() }

    /// Fügt einen Knoten hinzu (oder findet bestehenden). Gibt Klassen-ID.
    pub fn add(&mut self, node: ENode) -> EClassId {
        let node = self.canonicalize(&node);
        if let Some(&id) = self.hashcons.get(&node) {
            return self.uf.find(id);
        }
        let id = self.uf.make_set();
        self.hashcons.insert(node.clone(), id);
        self.classes.entry(id).or_default().push(node);
        id
    }

    pub fn find(&mut self, id: EClassId) -> EClassId { self.uf.find(id) }

    /// Vereinige zwei Klassen; verzögert, bis `rebuild` aufgerufen wird.
    pub fn union(&mut self, a: EClassId, b: EClassId) {
        let ra = self.uf.find(a);
        let rb = self.uf.find(b);
        if ra != rb {
            self.pending_union.push((ra, rb));
        }
    }

    /// Nach einem Burst von Unions: Knoten neu kanonisieren und Klassen
    /// zusammenziehen, bis Fixpunkt.
    pub fn rebuild(&mut self) {
        while !self.pending_union.is_empty() {
            let pending = std::mem::take(&mut self.pending_union);
            for (a, b) in pending {
                let ra = self.uf.find(a);
                let rb = self.uf.find(b);
                if ra == rb { continue; }
                let keep = self.uf.union(a, b);
                let drop = if keep == ra { rb } else { ra };
                if let Some(nodes) = self.classes.remove(&drop) {
                    self.classes.entry(keep).or_default().extend(nodes);
                }
            }
            // Re-hashcons mit frisch kanonisierten IDs.
            let old = std::mem::take(&mut self.hashcons);
            for (node, id) in old {
                let cn = self.canonicalize(&node);
                let rid = self.uf.find(id);
                if let Some(&existing) = self.hashcons.get(&cn) {
                    if self.uf.find(existing) != rid {
                        self.pending_union.push((existing, rid));
                    }
                } else {
                    self.hashcons.insert(cn, rid);
                }
            }
        }
    }

    fn canonicalize(&mut self, node: &ENode) -> ENode {
        match node {
            ENode::Const(_) | ENode::Var(_) => node.clone(),
            ENode::BinOp(op, a, b) => {
                ENode::BinOp(*op, self.uf.find(*a), self.uf.find(*b))
            }
        }
    }

    /// Extraktion: bester Term aus der Klasse laut `cost`.
    /// Kosten sind rekursiv — `cost(node) + Σ cost(children)`.
    pub fn extract(&mut self, root: EClassId, cost: impl Fn(&ENode) -> u32 + Copy) -> Term {
        let root = self.uf.find(root);
        let mut memo: HashMap<EClassId, (u32, Term)> = HashMap::new();
        let mut on_stack: HashSet<EClassId> = HashSet::new();
        self.extract_rec(root, cost, &mut memo, &mut on_stack)
            .expect("extraction failed")
    }

    fn extract_rec(
        &mut self,
        id: EClassId,
        cost: impl Fn(&ENode) -> u32 + Copy,
        memo: &mut HashMap<EClassId, (u32, Term)>,
        on_stack: &mut HashSet<EClassId>,
    ) -> Option<Term> {
        let id = self.uf.find(id);
        if let Some((_, t)) = memo.get(&id) { return Some(t.clone()); }
        if !on_stack.insert(id) { return None; }

        let nodes: Vec<ENode> = self.classes.get(&id).cloned().unwrap_or_default();
        let mut best: Option<(u32, Term)> = None;
        for node in nodes.iter() {
            // Jede Alternative wird einzeln probiert; wenn eine in einen
            // Zyklus läuft, überspringen wir sie statt die ganze Klasse
            // scheitern zu lassen.
            let candidate: Option<Term> = match node {
                ENode::Const(v) => Some(Term::Const(*v)),
                ENode::Var(s)   => Some(Term::Var(s.clone())),
                ENode::BinOp(op, a, b) => {
                    let la = self.extract_rec(*a, cost, memo, on_stack);
                    let lb = self.extract_rec(*b, cost, memo, on_stack);
                    match (la, lb) {
                        (Some(la), Some(lb)) => Some(Term::BinOp(*op, Box::new(la), Box::new(lb))),
                        _ => None,
                    }
                }
            };
            if let Some(term) = candidate {
                let total_cost = term_cost(&term, cost);
                if best.as_ref().map_or(true, |(c, _)| total_cost < *c) {
                    best = Some((total_cost, term));
                }
            }
        }
        on_stack.remove(&id);
        if let Some(b) = best.clone() {
            memo.insert(id, b);
        }
        best.map(|(_, t)| t)
    }

    pub fn dump(&self) -> String {
        let mut out = String::new();
        let mut ids: Vec<&EClassId> = self.classes.keys().collect();
        ids.sort();
        for id in ids {
            out += &format!("class {id}:\n");
            for n in &self.classes[id] {
                out += &format!("  {n:?}\n");
            }
        }
        out
    }
}

#[derive(Debug, Clone)]
pub enum Term {
    Const(i64),
    Var(String),
    BinOp(BinOp, Box<Term>, Box<Term>),
}

pub fn term_cost(t: &Term, cost: impl Fn(&ENode) -> u32 + Copy) -> u32 {
    match t {
        Term::Const(_) => cost(&ENode::Const(0)),
        Term::Var(_) => cost(&ENode::Var(String::new())),
        Term::BinOp(op, a, b) => {
            cost(&ENode::BinOp(*op, 0, 0)) + term_cost(a, cost) + term_cost(b, cost)
        }
    }
}

// ----- Pattern-Matching + Rewrite-Anwendung -----

#[derive(Debug, Clone)]
pub enum Pattern {
    Any(String),                               // bindet an Variable
    Const(i64),
    BinOp(BinOp, Box<Pattern>, Box<Pattern>),
}

pub type Bindings = HashMap<String, EClassId>;

impl EGraph {
    /// Findet alle (eclass, binding)-Paare in denen `pat` matcht.
    pub fn match_all(&mut self, pat: &Pattern) -> Vec<(EClassId, Bindings)> {
        let ids: Vec<EClassId> = self.classes.keys().copied().collect();
        let mut out = Vec::new();
        for id in ids {
            let id = self.uf.find(id);
            let bindings = self.try_match(id, pat);
            for b in bindings {
                out.push((id, b));
            }
        }
        out
    }

    fn try_match(&mut self, id: EClassId, pat: &Pattern) -> Vec<Bindings> {
        let id = self.uf.find(id);
        let nodes: Vec<ENode> = self.classes.get(&id).cloned().unwrap_or_default();
        let mut out = Vec::new();
        for node in &nodes {
            match (pat, node) {
                (Pattern::Any(name), _) => {
                    let mut b = Bindings::new();
                    b.insert(name.clone(), id);
                    out.push(b);
                }
                (Pattern::Const(v), ENode::Const(w)) if v == w => {
                    out.push(Bindings::new());
                }
                (Pattern::BinOp(op_p, la, lb), ENode::BinOp(op, a, b)) if op_p == op => {
                    let bs_a = self.try_match(*a, la);
                    for ba in bs_a {
                        let bs_b = self.try_match(*b, lb);
                        for bb in bs_b {
                            if let Some(merged) = merge_bindings(&ba, &bb) {
                                out.push(merged);
                            }
                        }
                    }
                }
                _ => {}
            }
        }
        out
    }

    pub fn build_from_pattern(&mut self, pat: &Pattern, b: &Bindings) -> EClassId {
        match pat {
            Pattern::Any(name) => b[name],
            Pattern::Const(v) => self.add(ENode::Const(*v)),
            Pattern::BinOp(op, l, r) => {
                let a = self.build_from_pattern(l, b);
                let c = self.build_from_pattern(r, b);
                self.add(ENode::BinOp(*op, a, c))
            }
        }
    }
}

fn merge_bindings(a: &Bindings, b: &Bindings) -> Option<Bindings> {
    let mut out = a.clone();
    for (k, v) in b {
        match out.get(k) {
            Some(existing) if existing != v => return None,
            _ => { out.insert(k.clone(), *v); }
        }
    }
    Some(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn hashcons_basic() {
        let mut g = EGraph::new();
        let a = g.add(ENode::Const(1));
        let b = g.add(ENode::Const(1));
        assert_eq!(g.find(a), g.find(b));
    }

    #[test]
    fn union_merges_classes() {
        let mut g = EGraph::new();
        let c1 = g.add(ENode::Const(1));
        let c2 = g.add(ENode::Const(2));
        g.union(c1, c2);
        g.rebuild();
        assert_eq!(g.find(c1), g.find(c2));
    }

    #[test]
    fn pattern_matches_binop() {
        let mut g = EGraph::new();
        let x = g.add(ENode::Var("x".into()));
        let two = g.add(ENode::Const(2));
        let expr = g.add(ENode::BinOp(BinOp::Mul, x, two));
        let pat = Pattern::BinOp(
            BinOp::Mul,
            Box::new(Pattern::Any("y".into())),
            Box::new(Pattern::Const(2)),
        );
        let matches = g.match_all(&pat);
        assert!(matches.iter().any(|(id, b)| *id == g.find(expr) && b["y"] == g.find(x)));
    }
}
