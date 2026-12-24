//! Phi-Elimination.
//!
//! Für jeden Phi-Knoten im Zielblock: Füge in jedem Vorgänger vor dessen
//! Terminator Copy-Instruktionen ein, dann entferne die Phis.
//!
//! Lost-copy/swap-Problem: tritt bei strukturiertem Lowering nicht auf,
//! weil die Phis im selben Block alle *gleichzeitig* vom selben Pred
//! kommen und keine wechselseitigen Abhängigkeiten konstruierbar sind.

use std::collections::HashMap;

use crate::ir::{BlockId, Function, Instr, Module, VReg};

pub fn eliminate_phis(m: &mut Module) {
    for f in &mut m.functions { eliminate_phis_in(f); }
}

pub fn eliminate_phis_in(f: &mut Function) {
    let blocks_with_phis: Vec<BlockId> = f.blocks.iter()
        .filter(|b| !b.phis.is_empty())
        .map(|b| b.id)
        .collect();
    for block_id in blocks_with_phis {
        let phis = std::mem::take(&mut f.block_mut(block_id).phis);
        let mut by_pred: HashMap<BlockId, Vec<(VReg, VReg)>> = HashMap::new();
        for phi in phis {
            for (pred, v) in phi.incoming {
                by_pred.entry(pred).or_default().push((phi.dst, v));
            }
        }
        for (pred, copies) in by_pred {
            let pb = f.block_mut(pred);
            for (dst, src) in copies {
                pb.instrs.push(Instr::Copy { dst, src });
            }
        }
    }
}
