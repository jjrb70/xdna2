//! Pass-Pipeline (T3) — mit Const-Fold, Copy-Prop und erweitertem Katalog.

pub mod autotune;
pub mod const_fold;
pub mod copy_prop;
pub mod egraph_opt;
pub mod phi_elim;
pub mod vec_autotune;
pub mod vec_fuzz;

use std::collections::HashSet;

use anyhow::Result;

use crate::ir::{Instr, Module, Terminator};

pub trait Pass {
    fn name(&self) -> &'static str;
    fn run(&mut self, m: &mut Module) -> Result<()>;
}

pub struct DeadInstrElim;

impl Pass for DeadInstrElim {
    fn name(&self) -> &'static str { "dead-instr-elim" }
    fn run(&mut self, m: &mut Module) -> Result<()> {
        for f in &mut m.functions {
            let mut used = HashSet::new();
            for b in &f.blocks {
                for phi in &b.phis { for (_, v) in &phi.incoming { used.insert(*v); } }
                for i in &b.instrs { for u in i.uses() { used.insert(u); } }
                match &b.term {
                    Terminator::Ret(Some(v)) => { used.insert(*v); }
                    Terminator::BrIf { cond, .. } => { used.insert(*cond); }
                    _ => {}
                }
            }
            for b in &mut f.blocks {
                b.phis.retain(|phi| used.contains(&phi.dst));
                b.instrs.retain(|i| match i {
                    Instr::Const { dst, .. }
                    | Instr::Copy { dst, .. }
                    | Instr::BinOp { dst, .. } => used.contains(dst),
                    Instr::Call { .. } => true,
                });
            }
        }
        Ok(())
    }
}

pub fn run_default_pipeline(m: &mut Module) -> Result<()> {
    crate::ir::verify::verify_module(m)?;
    let mut passes: Vec<Box<dyn Pass>> = vec![
        Box::new(const_fold::ConstFold),
        Box::new(egraph_opt::EgraphOpt::default()),
        Box::new(const_fold::ConstFold),
        Box::new(copy_prop::CopyProp),
        Box::new(DeadInstrElim),
    ];
    for p in &mut passes { p.run(m)?; }
    crate::ir::verify::verify_module(m)?;
    Ok(())
}
