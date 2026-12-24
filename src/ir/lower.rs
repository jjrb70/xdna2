//! AST → SSA-CFG-Lowering mit if/else und while.
//!
//! Strukturierte SSA-Konstruktion: keine Dominanz-Frontier nötig, weil
//! die Quellsprache nur strukturierten Kontrollfluss hat. Phis entstehen
//! an natürlichen Merge-Punkten.

use std::collections::HashMap;

use anyhow::{anyhow, Result};

use crate::ast;
use crate::ir::{BasicBlock, BlockId, Function, Instr, Module, Phi, Terminator, VReg};

pub fn lower(prog: &ast::Program) -> Result<Module> {
    let mut m = Module::default();
    for f in &prog.funcs { m.functions.push(lower_func(f)?); }
    Ok(m)
}

fn lower_func(f: &ast::Func) -> Result<Function> {
    let mut b = SsaBuilder::new(&f.name);
    let entry = b.new_block();
    b.entry = entry;
    b.current = entry;
    for p in &f.params {
        let v = b.fresh_vreg();
        b.params.push(v);
        b.env.insert(p.name.clone(), v);
    }
    for s in &f.body { b.lower_stmt(s)?; }
    if !b.current_is_terminated() { b.finish_current_with(Terminator::Ret(None)); }
    b.finish()
}

#[derive(Default)]
struct SsaBuilder {
    name: String,
    params: Vec<VReg>,
    blocks: Vec<BasicBlock>,
    entry: BlockId,
    current: BlockId,
    env: HashMap<String, VReg>,
    next_vreg: u32,
    next_block: u32,
    terminated: Vec<BlockId>,
}

impl SsaBuilder {
    fn new(name: &str) -> Self {
        let mut s = Self::default();
        s.name = name.to_string();
        s
    }
    fn fresh_vreg(&mut self) -> VReg { let v = VReg(self.next_vreg); self.next_vreg += 1; v }
    fn new_block(&mut self) -> BlockId {
        let id = BlockId(self.next_block);
        self.next_block += 1;
        self.blocks.push(BasicBlock { id, phis: vec![], instrs: vec![], term: Terminator::Unreachable });
        id
    }
    fn block_mut(&mut self, id: BlockId) -> &mut BasicBlock {
        self.blocks.iter_mut().find(|b| b.id == id).expect("block id")
    }
    fn emit(&mut self, i: Instr) {
        let id = self.current;
        self.block_mut(id).instrs.push(i);
    }
    fn finish_current_with(&mut self, t: Terminator) {
        let id = self.current;
        self.block_mut(id).term = t;
        if !self.terminated.contains(&id) { self.terminated.push(id); }
    }
    fn current_is_terminated(&self) -> bool { self.terminated.contains(&self.current) }
    fn switch_to(&mut self, id: BlockId) { self.current = id; }

    fn finish(self) -> Result<Function> {
        for b in &self.blocks {
            if matches!(b.term, Terminator::Unreachable) {
                return Err(anyhow!("block {} hat keinen Terminator", b.id));
            }
        }
        Ok(Function {
            name: self.name, params: self.params, blocks: self.blocks,
            entry: self.entry, next_vreg: self.next_vreg,
        })
    }

    fn lower_stmt(&mut self, s: &ast::Stmt) -> Result<()> {
        if self.current_is_terminated() { return Ok(()); }
        match s {
            ast::Stmt::Decl { name, init, .. } => {
                let v = if let Some(e) = init { self.lower_expr(e)? }
                        else { let v = self.fresh_vreg(); self.emit(Instr::Const { dst: v, value: 0 }); v };
                self.env.insert(name.clone(), v);
            }
            ast::Stmt::Assign { name, value } => {
                let r = self.lower_expr(value)?;
                self.env.insert(name.clone(), r);
            }
            ast::Stmt::Return(e) => {
                let r = self.lower_expr(e)?;
                self.finish_current_with(Terminator::Ret(Some(r)));
            }
            ast::Stmt::Block(bs) => { for s in bs { self.lower_stmt(s)?; } }
            ast::Stmt::If { cond, then, els } => self.lower_if(cond, then, els)?,
            ast::Stmt::While { cond, body } => self.lower_while(cond, body)?,
        }
        Ok(())
    }

    fn lower_expr(&mut self, e: &ast::Expr) -> Result<VReg> {
        Ok(match e {
            ast::Expr::Int(n) => { let v = self.fresh_vreg(); self.emit(Instr::Const { dst: v, value: *n }); v }
            ast::Expr::Var(name) => *self.env.get(name).ok_or_else(|| anyhow!("undefined: {name}"))?,
            ast::Expr::BinOp { op, lhs, rhs } => {
                let a = self.lower_expr(lhs)?;
                let b = self.lower_expr(rhs)?;
                let dst = self.fresh_vreg();
                self.emit(Instr::BinOp { op: *op, dst, a, b });
                dst
            }
            ast::Expr::Call { name, args } => {
                let argv: Vec<VReg> = args.iter().map(|a| self.lower_expr(a)).collect::<Result<_>>()?;
                let dst = self.fresh_vreg();
                self.emit(Instr::Call { dst: Some(dst), name: name.clone(), args: argv });
                dst
            }
        })
    }

    fn lower_if(&mut self, cond: &ast::Expr, then_s: &[ast::Stmt], else_s: &[ast::Stmt]) -> Result<()> {
        let v_cond = self.lower_expr(cond)?;
        let then_b = self.new_block();
        let else_b = self.new_block();
        let merge_b = self.new_block();
        self.finish_current_with(Terminator::BrIf { cond: v_cond, then_b, else_b });
        let env_before = self.env.clone();

        self.switch_to(then_b);
        self.env = env_before.clone();
        for s in then_s { self.lower_stmt(s)?; }
        let env_after_then = self.env.clone();
        let then_exit = self.current;
        let then_falls = !self.terminated.contains(&then_exit);
        if then_falls { self.finish_current_with(Terminator::Br(merge_b)); }

        self.switch_to(else_b);
        self.env = env_before.clone();
        for s in else_s { self.lower_stmt(s)?; }
        let env_after_else = self.env.clone();
        let else_exit = self.current;
        let else_falls = !self.terminated.contains(&else_exit)
            || matches!(self.block_mut(else_exit).term, Terminator::Br(b) if b == merge_b);
        let else_falls = else_falls && !matches!(self.block_mut(else_exit).term, Terminator::Ret(_));
        if !self.terminated.contains(&else_exit) { self.finish_current_with(Terminator::Br(merge_b)); }

        self.switch_to(merge_b);
        match (then_falls, else_falls) {
            (false, false) => { self.finish_current_with(Terminator::Ret(None)); }
            (true, false) => { self.env = env_after_then; }
            (false, true) => { self.env = env_after_else; }
            (true, true) => {
                let mut merged = HashMap::new();
                for (name, v_before) in &env_before {
                    let v_then = *env_after_then.get(name).unwrap_or(v_before);
                    let v_else = *env_after_else.get(name).unwrap_or(v_before);
                    if v_then == v_else {
                        merged.insert(name.clone(), v_then);
                    } else {
                        let dst = self.fresh_vreg();
                        self.block_mut(merge_b).phis.push(Phi {
                            dst, incoming: vec![(then_exit, v_then), (else_exit, v_else)],
                        });
                        merged.insert(name.clone(), dst);
                    }
                }
                self.env = merged;
            }
        }
        Ok(())
    }

    fn lower_while(&mut self, cond: &ast::Expr, body_s: &[ast::Stmt]) -> Result<()> {
        let entry_block = self.current;
        let entry_env = self.env.clone();
        let header_b = self.new_block();
        let body_b = self.new_block();
        let exit_b = self.new_block();
        self.finish_current_with(Terminator::Br(header_b));

        let mut header_phis: HashMap<String, VReg> = HashMap::new();
        for name in entry_env.keys() {
            header_phis.insert(name.clone(), self.fresh_vreg());
        }

        self.switch_to(header_b);
        self.env = header_phis.iter().map(|(n, v)| (n.clone(), *v)).collect();
        let header_env = self.env.clone();
        let v_cond = self.lower_expr(cond)?;
        self.finish_current_with(Terminator::BrIf { cond: v_cond, then_b: body_b, else_b: exit_b });

        self.switch_to(body_b);
        self.env = header_env.clone();
        for s in body_s { self.lower_stmt(s)?; }
        let env_after_body = self.env.clone();
        let body_exit = self.current;
        if !self.terminated.contains(&body_exit) { self.finish_current_with(Terminator::Br(header_b)); }

        for (name, dst) in &header_phis {
            let v_entry = entry_env[name];
            let v_latch = *env_after_body.get(name).unwrap_or(&v_entry);
            self.block_mut(header_b).phis.push(Phi {
                dst: *dst,
                incoming: vec![(entry_block, v_entry), (body_exit, v_latch)],
            });
        }

        self.switch_to(exit_b);
        self.env = header_env;
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ast, lexer};

    fn compile(src: &str) -> Module {
        let toks = lexer::tokenize(src).unwrap();
        let prog = ast::parse(&toks).unwrap();
        lower(&prog).unwrap()
    }

    #[test]
    fn straight_line() {
        let m = compile("int32 f(int32 x) { x = x + 1; return x; }");
        assert_eq!(m.functions[0].blocks.len(), 1);
    }

    #[test]
    fn if_creates_phi() {
        let src = "int32 f(int32 c, int32 a, int32 b) { int32 r = 0; if (c) { r = a; } else { r = b; } return r; }";
        let m = compile(src);
        let f = &m.functions[0];
        let has_phi = f.blocks.iter().any(|b| !b.phis.is_empty());
        assert!(has_phi);
    }

    #[test]
    fn while_header_phis() {
        let src = "int32 f(int32 n) { int32 i = 0; while (n) { i = i + 1; n = n - 1; } return i; }";
        let m = compile(src);
        let header = m.functions[0].blocks.iter().find(|b| !b.phis.is_empty()).unwrap();
        assert!(header.phis.len() >= 2);
    }
}
