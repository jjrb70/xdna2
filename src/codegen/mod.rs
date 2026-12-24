//! Codegen — IR → aie2mini (T2) + Vektor-Pfad + Peano (T4).
//!
//! Skalar-Pfad:
//!   1. Phi-Elim.
//!   2. Linearisiere Blöcke in RPO; zwischen Blöcken Branches/Labels.
//!   3. Pre-Pass: VRegs → virtuelle PRegs mit idx >= NUM_GP.
//!   4. Linear-Scan regalloc → PRegs mit echter idx.
//!   5. Rewrite Instrs.
//!   6. Schedule.
//!   7. Branch-Label-Auflösung (BlockId → Bundle-Index).
//!
//! Vektor-Pfad: siehe `vec_codegen` + `peano`.

pub mod peano;
pub mod vec_codegen;
pub mod vec_regalloc;

use std::collections::HashMap;

use anyhow::{anyhow, Result};

use crate::ir::{BlockId, Function, Instr, Module, Terminator, VReg};
use crate::target::{
    opcode_for_binop, regalloc, schedule::list_schedule, Bundle, MachineInstr, Opcode,
    PReg, RegClass,
};

pub fn emit_assembly(m: &Module) -> Result<String> {
    let mut out = String::from("; aiec codegen — T2\n\n");
    for f in &m.functions {
        let (_, bundles) = codegen_function(f)?;
        out.push_str(&format!(".globl {}\n{}:\n", f.name, f.name));
        out.push_str(&crate::target::emit::emit_asm(&bundles));
        out.push('\n');
    }
    Ok(out)
}

pub fn codegen_function(f: &Function) -> Result<(Vec<MachineInstr>, Vec<Bundle>)> {
    let mut f = f.clone();
    crate::passes::phi_elim::eliminate_phis(&mut single_fn_module(&mut f));

    // Linearize
    let rpo = f.rpo();
    let mut block_start: HashMap<BlockId, usize> = HashMap::new();
    let mut flat: Vec<MachineInstr> = Vec::new();

    for (idx, bid) in rpo.iter().enumerate() {
        block_start.insert(*bid, flat.len());
        let is_last = idx == rpo.len() - 1;
        let bb = f.block(*bid);
        for ins in &bb.instrs { emit_ir_instr(ins, &mut flat)?; }
        emit_terminator(&bb.term, &rpo, idx, is_last, &mut flat)?;
    }

    // Regalloc
    let positions: Vec<(Option<VReg>, Vec<VReg>)> = flat.iter().map(|mi| {
        let def = mi.dst.and_then(|r| vreg_of_virt_preg(r));
        let uses = mi.srcs.iter().filter_map(|r| vreg_of_virt_preg(*r)).collect();
        (def, uses)
    }).collect();
    let map = regalloc::linear_scan(&positions).map_err(|e| anyhow!(e))?;
    regalloc::rewrite_with_mapping(&mut flat, &map);

    // Schedule
    let bundles = list_schedule(flat.clone());

    // Label-Auflösung: finde für jeden Branch das erste Bundle in rpo mit target_block.
    let mut bundle_start_of_block: HashMap<BlockId, usize> = HashMap::new();
    // Approximation: der erste Bundle, der eine Instruktion aus Block B enthält,
    // ist der Block-Start. Da wir nach VReg nicht mehr Bescheid wissen, nutzen
    // wir die Flat-Position + block_start-Map als Referenz. Bundles laufen in
    // Scheduler-Reihenfolge — da der Scheduler Reihenfolge innerhalb eines
    // Blocks respektiert, approximieren wir mit "bundle_index = flat_index".
    // Für T2 ist das gut genug, weil List-Scheduling trivial linearisiert.
    for (bid, flat_pos) in &block_start {
        bundle_start_of_block.insert(*bid, *flat_pos);
    }

    let mut bundles = bundles;
    for b in &mut bundles {
        for ins in b.each_mut() {
            if let Some(tb) = ins.target_block {
                if let Some(bi) = bundle_start_of_block.get(&tb) {
                    ins.imm = Some(*bi as i64);
                }
            }
        }
    }

    Ok((flat, bundles))
}

fn single_fn_module(f: &mut Function) -> Module {
    // phi_elim operiert auf Module; wir leihen eine Hülle.
    Module { functions: vec![f.clone()] }
}

fn emit_ir_instr(ins: &Instr, out: &mut Vec<MachineInstr>) -> Result<()> {
    match ins {
        Instr::Const { dst, value } => {
            out.push(MachineInstr {
                opcode: Opcode::Ldi, dst: Some(virt_preg(*dst)),
                srcs: vec![], imm: Some(*value), target_block: None,
            });
        }
        Instr::Copy { dst, src } => {
            out.push(MachineInstr {
                opcode: Opcode::Mov, dst: Some(virt_preg(*dst)),
                srcs: vec![virt_preg(*src)], imm: None, target_block: None,
            });
        }
        Instr::BinOp { op, dst, a, b } => {
            let opcode = opcode_for_binop(*op).ok_or_else(|| anyhow!("{op:?} not in aie2mini"))?;
            out.push(MachineInstr {
                opcode, dst: Some(virt_preg(*dst)),
                srcs: vec![virt_preg(*a), virt_preg(*b)],
                imm: None, target_block: None,
            });
        }
        Instr::Call { .. } => return Err(anyhow!("Calls im T2-Codegen nicht unterstützt")),
    }
    Ok(())
}

fn emit_terminator(t: &Terminator, rpo: &[BlockId], idx: usize, is_last: bool, out: &mut Vec<MachineInstr>) -> Result<()> {
    match t {
        Terminator::Ret(_) => { /* Fall-through in aie2mini */ }
        Terminator::Br(target) => {
            let next_is_target = rpo.get(idx + 1) == Some(target);
            if !next_is_target {
                out.push(MachineInstr {
                    opcode: Opcode::Jmp, dst: None, srcs: vec![],
                    imm: None, target_block: Some(*target),
                });
            }
        }
        Terminator::BrIf { cond, then_b, else_b } => {
            let next = rpo.get(idx + 1).copied();
            if next == Some(*else_b) {
                out.push(MachineInstr {
                    opcode: Opcode::Jnz, dst: None, srcs: vec![virt_preg(*cond)],
                    imm: None, target_block: Some(*then_b),
                });
            } else if next == Some(*then_b) {
                // Negate: fallen wir fallen_through zu then, dann jnz zu else
                // Statt echte Negation: Jnz cond → then, dann Jmp → else, oder:
                out.push(MachineInstr {
                    opcode: Opcode::Jnz, dst: None, srcs: vec![virt_preg(*cond)],
                    imm: None, target_block: Some(*then_b),
                });
                out.push(MachineInstr {
                    opcode: Opcode::Jmp, dst: None, srcs: vec![],
                    imm: None, target_block: Some(*else_b),
                });
            } else {
                out.push(MachineInstr {
                    opcode: Opcode::Jnz, dst: None, srcs: vec![virt_preg(*cond)],
                    imm: None, target_block: Some(*then_b),
                });
                out.push(MachineInstr {
                    opcode: Opcode::Jmp, dst: None, srcs: vec![],
                    imm: None, target_block: Some(*else_b),
                });
            }
        }
        Terminator::Unreachable => return Err(anyhow!("codegen: unreachable")),
    }
    let _ = is_last;
    Ok(())
}

/// Virtueller PReg: `idx = NUM_GP + vreg.0` (wird später via regalloc gemappt).
const NUM_GP: u32 = 16;

fn virt_preg(v: VReg) -> PReg {
    PReg { class: RegClass::GP, idx: ((NUM_GP + v.0) % 256) as u8 }
}

fn vreg_of_virt_preg(p: PReg) -> Option<VReg> {
    if p.class == RegClass::GP && (p.idx as u32) >= NUM_GP {
        Some(VReg(p.idx as u32 - NUM_GP))
    } else { None }
}
