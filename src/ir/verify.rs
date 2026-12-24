//! IR-Verifier — CFG-aware SSA-Well-Formedness.

use std::collections::HashSet;

use anyhow::{anyhow, Result};

use crate::ir::{BlockId, Function, Module, Terminator, VReg};

pub fn verify_module(m: &Module) -> Result<()> {
    for f in &m.functions { verify_function(f).map_err(|e| anyhow!("in @{}: {}", f.name, e))?; }
    Ok(())
}

pub fn verify_function(f: &Function) -> Result<()> {
    let block_ids: HashSet<BlockId> = f.blocks.iter().map(|b| b.id).collect();
    if !block_ids.contains(&f.entry) { return Err(anyhow!("entry {} existiert nicht", f.entry)); }

    let mut defs: HashSet<VReg> = f.params.iter().copied().collect();
    for b in &f.blocks {
        for phi in &b.phis {
            if !defs.insert(phi.dst) { return Err(anyhow!("{}: phi redef {}", b.id, phi.dst)); }
        }
        for i in &b.instrs {
            if let Some(d) = i.def() {
                if !defs.insert(d) { return Err(anyhow!("{}: redef {}", b.id, d)); }
            }
        }
    }

    let preds = f.predecessors();
    let empty: Vec<BlockId> = Vec::new();
    for b in &f.blocks {
        match &b.term {
            Terminator::Unreachable => return Err(anyhow!("{}: terminator ist Unreachable", b.id)),
            Terminator::Br(t) => {
                if !block_ids.contains(t) { return Err(anyhow!("{}: branch zu {} existiert nicht", b.id, t)); }
            }
            Terminator::BrIf { then_b, else_b, .. } => {
                if !block_ids.contains(then_b) { return Err(anyhow!("{}: branch zu {} existiert nicht", b.id, then_b)); }
                if !block_ids.contains(else_b) { return Err(anyhow!("{}: branch zu {} existiert nicht", b.id, else_b)); }
            }
            _ => {}
        }
        let preds_of = preds.get(&b.id).unwrap_or(&empty);
        for phi in &b.phis {
            if phi.incoming.len() != preds_of.len() {
                return Err(anyhow!("{}: phi {} hat {} incoming, erwartet {}",
                    b.id, phi.dst, phi.incoming.len(), preds_of.len()));
            }
            let incs: HashSet<BlockId> = phi.incoming.iter().map(|(b, _)| *b).collect();
            for p in preds_of {
                if !incs.contains(p) { return Err(anyhow!("{}: phi {} fehlt incoming für {}", b.id, phi.dst, p)); }
            }
        }
        for i in &b.instrs {
            for u in i.uses() {
                if !defs.contains(&u) { return Err(anyhow!("{}: use von undef {}", b.id, u)); }
            }
        }
        for phi in &b.phis {
            for (_, v) in &phi.incoming {
                if !defs.contains(v) { return Err(anyhow!("{}: phi incoming use undef {}", b.id, v)); }
            }
        }
        for u in b.term.uses() {
            if !defs.contains(&u) { return Err(anyhow!("{}: term use undef {}", b.id, u)); }
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ast, ir, lexer};
    fn compile(src: &str) -> Module {
        let toks = lexer::tokenize(src).unwrap();
        let prog = ast::parse(&toks).unwrap();
        ir::lower(&prog).unwrap()
    }
    #[test]
    fn lowered_verifies() {
        for src in &[
            "int32 id(int32 x) { return x; }",
            "int32 f(int32 c) { int32 r = 0; if (c) { r = 1; } else { r = 2; } return r; }",
            "int32 g(int32 n) { int32 i = 0; while (n) { i = i + 1; n = n - 1; } return i; }",
        ] { verify_module(&compile(src)).expect(src); }
    }
}
