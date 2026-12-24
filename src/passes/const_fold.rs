//! Konstanten-Faltung direkt auf IR (ohne E-Graph-Umweg).
//!
//! Scannt jeden Block, ersetzt `BinOp a, b` wo a und b Const sind durch
//! `Const value`.

use std::collections::HashMap;

use anyhow::Result;

use crate::ast::BinOp;
use crate::ir::interp::eval_binop;
use crate::ir::{Instr, Module, VReg};
use crate::passes::Pass;

pub struct ConstFold;

impl Pass for ConstFold {
    fn name(&self) -> &'static str { "const-fold" }
    fn run(&mut self, m: &mut Module) -> Result<()> {
        for f in &mut m.functions {
            // Konstanten-Werte pro VReg.
            let mut consts: HashMap<VReg, i32> = HashMap::new();
            for b in &mut f.blocks {
                let mut new_instrs: Vec<Instr> = Vec::new();
                for ins in &b.instrs {
                    let mut replaced = false;
                    if let Instr::Const { dst, value } = ins {
                        consts.insert(*dst, *value as i32);
                    }
                    if let Instr::BinOp { op, dst, a, b: rb } = ins {
                        if let (Some(va), Some(vb)) = (consts.get(a), consts.get(rb)) {
                            if let Ok(r) = eval_binop(*op, *va, *vb) {
                                new_instrs.push(Instr::Const { dst: *dst, value: r as i64 });
                                consts.insert(*dst, r);
                                replaced = true;
                            }
                        }
                    }
                    if let Instr::Copy { dst, src } = ins {
                        if let Some(v) = consts.get(src) {
                            consts.insert(*dst, *v);
                        }
                    }
                    if !replaced { new_instrs.push(ins.clone()); }
                }
                b.instrs = new_instrs;
            }
        }
        let _ = BinOp::Add;
        Ok(())
    }
}
