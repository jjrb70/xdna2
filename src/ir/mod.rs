//! IR — SSA mit Control-Flow-Graph (T2).

pub mod egraph;
pub mod interp;
pub mod lower;
pub mod rewrites;
pub mod verify;

use std::collections::HashMap;
use std::fmt;

use crate::ast;

pub use lower::lower;

#[derive(Debug, Copy, Clone, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct VReg(pub u32);
impl fmt::Display for VReg {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result { write!(f, "%v{}", self.0) }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Default)]
pub struct BlockId(pub u32);
impl fmt::Display for BlockId {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result { write!(f, "bb{}", self.0) }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Instr {
    Const { dst: VReg, value: i64 },
    Copy  { dst: VReg, src: VReg },
    BinOp { op: ast::BinOp, dst: VReg, a: VReg, b: VReg },
    Call  { dst: Option<VReg>, name: String, args: Vec<VReg> },
}

impl Instr {
    pub fn def(&self) -> Option<VReg> {
        match self {
            Instr::Const { dst, .. } | Instr::Copy { dst, .. } | Instr::BinOp { dst, .. } => Some(*dst),
            Instr::Call { dst, .. } => *dst,
        }
    }
    pub fn uses(&self) -> Vec<VReg> {
        match self {
            Instr::Const { .. } => vec![],
            Instr::Copy { src, .. } => vec![*src],
            Instr::BinOp { a, b, .. } => vec![*a, *b],
            Instr::Call { args, .. } => args.clone(),
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Phi { pub dst: VReg, pub incoming: Vec<(BlockId, VReg)> }

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Terminator {
    Ret(Option<VReg>),
    Br(BlockId),
    BrIf { cond: VReg, then_b: BlockId, else_b: BlockId },
    Unreachable,
}

impl Terminator {
    pub fn successors(&self) -> Vec<BlockId> {
        match self {
            Terminator::Ret(_) | Terminator::Unreachable => vec![],
            Terminator::Br(b) => vec![*b],
            Terminator::BrIf { then_b, else_b, .. } => vec![*then_b, *else_b],
        }
    }
    pub fn uses(&self) -> Vec<VReg> {
        match self {
            Terminator::Ret(Some(v)) => vec![*v],
            Terminator::BrIf { cond, .. } => vec![*cond],
            _ => vec![],
        }
    }
}

#[derive(Debug, Clone)]
pub struct BasicBlock {
    pub id: BlockId,
    pub phis: Vec<Phi>,
    pub instrs: Vec<Instr>,
    pub term: Terminator,
}

#[derive(Debug, Clone)]
pub struct Function {
    pub name: String,
    pub params: Vec<VReg>,
    pub blocks: Vec<BasicBlock>,
    pub entry: BlockId,
    pub next_vreg: u32,
}

impl Function {
    pub fn block(&self, id: BlockId) -> &BasicBlock {
        self.blocks.iter().find(|b| b.id == id).expect("block id")
    }
    pub fn block_mut(&mut self, id: BlockId) -> &mut BasicBlock {
        self.blocks.iter_mut().find(|b| b.id == id).expect("block id")
    }
    pub fn fresh_vreg(&mut self) -> VReg { let v = VReg(self.next_vreg); self.next_vreg += 1; v }
    pub fn predecessors(&self) -> HashMap<BlockId, Vec<BlockId>> {
        let mut out: HashMap<BlockId, Vec<BlockId>> = HashMap::new();
        for b in &self.blocks {
            for s in b.term.successors() { out.entry(s).or_default().push(b.id); }
        }
        out
    }
    pub fn rpo(&self) -> Vec<BlockId> {
        let mut visited = std::collections::HashSet::new();
        let mut post = Vec::new();
        fn dfs(f: &Function, id: BlockId, v: &mut std::collections::HashSet<BlockId>, p: &mut Vec<BlockId>) {
            if !v.insert(id) { return; }
            for s in f.block(id).term.successors() { dfs(f, s, v, p); }
            p.push(id);
        }
        dfs(self, self.entry, &mut visited, &mut post);
        post.reverse();
        post
    }
}

#[derive(Debug, Clone, Default)]
pub struct Module { pub functions: Vec<Function> }

impl fmt::Display for Module {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        for func in &self.functions {
            let ps: Vec<String> = func.params.iter().map(|v| v.to_string()).collect();
            writeln!(f, "function @{}({}) entry={} {{", func.name, ps.join(", "), func.entry)?;
            for b in &func.blocks {
                writeln!(f, "  {}:", b.id)?;
                for phi in &b.phis {
                    let inc: Vec<String> = phi.incoming.iter().map(|(b, v)| format!("[{}: {}]", b, v)).collect();
                    writeln!(f, "    {} = phi {}", phi.dst, inc.join(", "))?;
                }
                for i in &b.instrs { writeln!(f, "    {}", render_instr(i))?; }
                writeln!(f, "    {}", render_term(&b.term))?;
            }
            writeln!(f, "}}")?;
        }
        Ok(())
    }
}

fn render_instr(i: &Instr) -> String {
    match i {
        Instr::Const { dst, value } => format!("{dst} = const {value}"),
        Instr::Copy { dst, src } => format!("{dst} = copy {src}"),
        Instr::BinOp { op, dst, a, b } => format!("{dst} = {op:?} {a}, {b}"),
        Instr::Call { dst, name, args } => {
            let as_: Vec<String> = args.iter().map(|v| v.to_string()).collect();
            match dst {
                Some(d) => format!("{d} = call {name}({})", as_.join(", ")),
                None => format!("call {name}({})", as_.join(", ")),
            }
        }
    }
}

fn render_term(t: &Terminator) -> String {
    match t {
        Terminator::Ret(Some(v)) => format!("ret {v}"),
        Terminator::Ret(None) => "ret".to_string(),
        Terminator::Br(b) => format!("br {b}"),
        Terminator::BrIf { cond, then_b, else_b } => format!("br_if {cond}, {then_b}, {else_b}"),
        Terminator::Unreachable => "unreachable".to_string(),
    }
}
