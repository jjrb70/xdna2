//! Copy-Propagation.
//!
//! Nach Phi-Elim entstehen viele `Copy dst, src`. Dieser Pass:
//! 1. Baut eine Union-Find über (dst → src)-Copies.
//! 2. Rewrite alle Uses auf den Repräsentanten.
//! 3. Entfernt überflüssige Copies (deren dst nicht mehr benötigt wird).
//!
//! Berücksichtigt SSA: Copy-Ketten sind acyclic, weil jede VReg genau
//! einmal definiert wird.

use std::collections::HashMap;

use anyhow::Result;

use crate::ir::{Instr, Module, Phi, Terminator, VReg};
use crate::passes::Pass;

pub struct CopyProp;

impl Pass for CopyProp {
    fn name(&self) -> &'static str { "copy-prop" }
    fn run(&mut self, m: &mut Module) -> Result<()> {
        for f in &mut m.functions {
            let mut canon: HashMap<VReg, VReg> = HashMap::new();
            for b in &f.blocks {
                for ins in &b.instrs {
                    if let Instr::Copy { dst, src } = ins {
                        let tgt = resolve(&canon, *src);
                        canon.insert(*dst, tgt);
                    }
                }
            }
            // Wende Mapping auf alle Uses an.
            for b in &mut f.blocks {
                for phi in &mut b.phis {
                    for (_, v) in &mut phi.incoming { *v = resolve(&canon, *v); }
                }
                for ins in &mut b.instrs {
                    let uses = ins.uses();
                    let new: Vec<VReg> = uses.iter().map(|v| resolve(&canon, *v)).collect();
                    apply_uses(ins, &new);
                }
                match &mut b.term {
                    Terminator::Ret(Some(v)) => *v = resolve(&canon, *v),
                    Terminator::BrIf { cond, .. } => *cond = resolve(&canon, *cond),
                    _ => {}
                }
            }
            // Entferne reine Copies.
            for b in &mut f.blocks {
                b.instrs.retain(|i| !matches!(i, Instr::Copy { .. }));
            }
            let _: HashMap<VReg, Phi> = HashMap::new();
        }
        Ok(())
    }
}

fn resolve(map: &HashMap<VReg, VReg>, v: VReg) -> VReg {
    let mut cur = v;
    let mut hops = 0;
    while let Some(next) = map.get(&cur) {
        if *next == cur { break; }
        cur = *next;
        hops += 1;
        if hops > 1000 { break; }
    }
    cur
}

fn apply_uses(ins: &mut Instr, new_uses: &[VReg]) {
    match ins {
        Instr::Const { .. } => {}
        Instr::Copy { src, .. } => { *src = new_uses[0]; }
        Instr::BinOp { a, b, .. } => { *a = new_uses[0]; *b = new_uses[1]; }
        Instr::Call { args, .. } => {
            for (i, a) in args.iter_mut().enumerate() { *a = new_uses[i]; }
        }
    }
}
