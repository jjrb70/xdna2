//! Vektor-Codegen: IR mit Vektor-Intrinsic-Calls → `Vec<VecInstr>`.
//!
//! Erwartung: eine Funktion mit nur einem Block, bestehend aus Calls
//! auf Vektor-Intrinsics (`vld`, `vst`, `vadd`, `vmul`, `vmac`, `vsplat`,
//! `vsrs`, `vreduce_sum`) + Skalar-Const/BinOp für Adressen/Shift-Werte.
//!
//! VReg → PReg-Allokation:
//! - Vektor-produzierende Intrinsics (`vld`, `vadd`, `vsplat`, `vsrs`):
//!   alloziere einen neuen Vec-PReg (idx wächst linear modulo 8)
//! - Akku-produzierende (`vmul`, `vmac`): Acc-PReg
//! - Skalare (`vreduce_sum` ret, Const/BinOp): GP-PReg
//!
//! Für T4 ist der Allokator trivial (round-robin); Spill wird nicht
//! behandelt — ein echter Chaitin-Briggs für Vec-Klasse käme in T5.

use std::collections::HashMap;

use anyhow::{anyhow, Result};

use crate::ast::BinOp;
use crate::ir::{BlockId, Function, Instr, Terminator, VReg};
use crate::passes::phi_elim::eliminate_phis_in;
use crate::target::vec::{vbr, vbr_if, vlabel, vret, VecInstr, VecOpcode};
use crate::target::{PReg, RegClass};

const VEC_REGS: u8 = 16;
const ACC_REGS: u8 = 8;
const GP_REGS: u8 = 16;

#[derive(Debug, Clone, Copy)]
enum RegKind { Vec, Acc, Gp }

/// Reverse-Post-Order-Traversal der Blöcke (CFG).
fn rpo(f: &Function) -> Vec<BlockId> {
    let mut order = Vec::new();
    let mut visited = std::collections::HashSet::new();
    fn walk(f: &Function, b: BlockId, visited: &mut std::collections::HashSet<BlockId>, order: &mut Vec<BlockId>) {
        if !visited.insert(b) { return; }
        let succs: Vec<BlockId> = match &f.block(b).term {
            Terminator::Br(t) => vec![*t],
            Terminator::BrIf { then_b, else_b, .. } => vec![*then_b, *else_b],
            _ => vec![],
        };
        for s in succs { walk(f, s, visited, order); }
        order.push(b);
    }
    walk(f, f.entry, &mut visited, &mut order);
    order.reverse();
    order
}

pub fn lower_function(f: &Function) -> Result<Vec<VecInstr>> {
    // Multi-Block-Pfad (T5): Phi-Elim zu Copies, dann RPO-Emission mit
    // Labels + Branches. Single-Block-Fall bleibt effizient (keine Labels).
    let mut f_owned = f.clone();
    eliminate_phis_in(&mut f_owned);
    let order = rpo(&f_owned);
    let multi_block = order.len() > 1;

    let mut out: Vec<VecInstr> = Vec::new();
    let mut map: HashMap<VReg, PReg> = HashMap::new();
    let mut next_vec = 0u8;
    let mut next_acc = 0u8;
    let mut next_gp = 0u8;
    let mut const_value: HashMap<VReg, i32> = HashMap::new();

    // Parameter liegen in GP-Registern r0..r_n.
    for (i, p) in f_owned.params.iter().enumerate() {
        if i as u8 >= GP_REGS { return Err(anyhow!("zu viele params")); }
        map.insert(*p, PReg { class: RegClass::GP, idx: i as u8 });
        next_gp = next_gp.max((i + 1) as u8);
    }

    let mut alloc = |kind: RegKind, map: &mut HashMap<VReg, PReg>, dst: VReg,
                     nv: &mut u8, na: &mut u8, ng: &mut u8| -> Result<PReg> {
        let pr = match kind {
            RegKind::Vec => {
                if *nv >= VEC_REGS { return Err(anyhow!("out of vec regs")); }
                let p = PReg { class: RegClass::Vec, idx: *nv };
                *nv = (*nv + 1) % VEC_REGS;
                p
            }
            RegKind::Acc => {
                if *na >= ACC_REGS { return Err(anyhow!("out of acc regs")); }
                let p = PReg { class: RegClass::Acc, idx: *na };
                *na = (*na + 1) % ACC_REGS;
                p
            }
            RegKind::Gp => {
                if *ng >= GP_REGS { return Err(anyhow!("out of gp regs")); }
                let p = PReg { class: RegClass::GP, idx: *ng };
                *ng = (*ng + 1) % GP_REGS;
                p
            }
        };
        map.insert(dst, pr);
        Ok(pr)
    };

    // Multi-Block: iteriere Blöcke in RPO, emittiere Label + Instrs + Terminator.
    for (i_block, bid) in order.iter().enumerate() {
        let bb = f_owned.block(*bid);

        if multi_block && *bid != f_owned.entry {
            out.push(vlabel(bid.0 as i32));
        }

        for ins in &bb.instrs {
            match ins {
                Instr::Const { dst, value } => {
                    let _ = alloc(RegKind::Gp, &mut map, *dst, &mut next_vec, &mut next_acc, &mut next_gp)?;
                    const_value.insert(*dst, *value as i32);
                }
                Instr::Copy { dst, src } => {
                    if let Some(pr) = map.get(src).copied() { map.insert(*dst, pr); }
                    if let Some(c) = const_value.get(src).copied() { const_value.insert(*dst, c); }
                }
                Instr::BinOp { op, dst, a, b } => {
                    if let (Some(va), Some(vb)) = (const_value.get(a).copied(), const_value.get(b).copied()) {
                        let r = match op {
                            BinOp::Add => va.wrapping_add(vb),
                            BinOp::Sub => va.wrapping_sub(vb),
                            BinOp::Mul => va.wrapping_mul(vb),
                            BinOp::Shl => va.wrapping_shl(vb as u32 & 31),
                            _ => return Err(anyhow!("vec-codegen: op {op:?} nur const-faltbar")),
                        };
                        let _ = alloc(RegKind::Gp, &mut map, *dst, &mut next_vec, &mut next_acc, &mut next_gp)?;
                        const_value.insert(*dst, r);
                    } else {
                        match op {
                            BinOp::Add | BinOp::Sub | BinOp::Mul => {
                                let _ = alloc(RegKind::Gp, &mut map, *dst, &mut next_vec, &mut next_acc, &mut next_gp)?;
                            }
                            _ => return Err(anyhow!("vec-codegen: BinOp {op:?} auf nicht-const — nur Add/Sub/Mul")),
                        }
                    }
                }
                Instr::Call { dst, name, args } => {
                    let vi = lower_call(name, args, dst, &mut map, &const_value,
                        &mut next_vec, &mut next_acc, &mut next_gp)?;
                    if let Some(v) = vi { out.push(v); }
                }
            }
        }

        let next_block = order.get(i_block + 1).copied();
        match &bb.term {
            Terminator::Ret(_) => {
                if multi_block { out.push(vret()); }
            }
            Terminator::Br(t) => {
                if multi_block && next_block != Some(*t) {
                    out.push(vbr(t.0 as i32));
                }
            }
            Terminator::BrIf { cond, then_b, else_b } => {
                let cond_pr = map.get(cond).copied()
                    .ok_or_else(|| anyhow!("vec-codegen: cond VReg {cond} unallocated"))?;
                out.push(vbr_if(cond_pr, then_b.0 as i32));
                if next_block != Some(*else_b) {
                    out.push(vbr(else_b.0 as i32));
                }
            }
            Terminator::Unreachable => return Err(anyhow!("unreachable terminator")),
        }
    }
    if next_vec > VEC_REGS {
        return Err(anyhow!(
            "vec-codegen: {} Vec-Register gebraucht, nur {} verfügbar — Spill noch nicht implementiert (T5)",
            next_vec, VEC_REGS));
    }
    if next_acc > ACC_REGS {
        return Err(anyhow!(
            "vec-codegen: {} Acc-Register gebraucht, nur {} verfügbar",
            next_acc, ACC_REGS));
    }
    Ok(out)
}

fn lower_call(
    name: &str,
    args: &[VReg],
    dst: &Option<VReg>,
    map: &mut HashMap<VReg, PReg>,
    cv: &HashMap<VReg, i32>,
    nv: &mut u8, na: &mut u8, ng: &mut u8,
) -> Result<Option<VecInstr>> {
    let get_pr = |map: &HashMap<VReg, PReg>, v: &VReg| map.get(v).copied()
        .ok_or_else(|| anyhow!("vec-codegen: unalloced {v}"));
    // Allokatoren verfolgen die insgesamt vergebenen Register. Bei >N
    // aktiven VRegs würde Wrap-Around gelebte Werte überschreiben; wir
    // tracken den Maximalwert und werfen am Ende, wenn er VEC_REGS/ACC_REGS
    // überschreitet — bis Spill implementiert ist, bricht Kompilation
    // sauber ab statt leise falschen Code zu produzieren.
    let alloc_vec = |map: &mut HashMap<VReg, PReg>, nv: &mut u8, d: VReg| {
        let idx = *nv % VEC_REGS;
        let p = PReg { class: RegClass::Vec, idx };
        *nv = nv.saturating_add(1);
        map.insert(d, p);
        p
    };
    let alloc_acc = |map: &mut HashMap<VReg, PReg>, na: &mut u8, d: VReg| {
        let idx = *na % ACC_REGS;
        let p = PReg { class: RegClass::Acc, idx };
        *na = na.saturating_add(1);
        map.insert(d, p);
        p
    };
    let alloc_gp = |map: &mut HashMap<VReg, PReg>, ng: &mut u8, d: VReg| {
        let idx = *ng % GP_REGS;
        let p = PReg { class: RegClass::GP, idx };
        *ng = ng.saturating_add(1);
        map.insert(d, p);
        p
    };

    Ok(Some(match name {
        "vsplat" => {
            let imm = cv.get(&args[0]).copied().ok_or_else(|| anyhow!("vsplat: arg nicht const"))?;
            let d = dst.ok_or_else(|| anyhow!("vsplat needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VSplat, dst: Some(p), srcs: vec![], imm: Some(imm) }
        }
        "vld" => {
            let addr = cv.get(&args[0]).copied().ok_or_else(|| anyhow!("vld: addr nicht const"))?;
            let d = dst.ok_or_else(|| anyhow!("vld needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VLd, dst: Some(p), srcs: vec![], imm: Some(addr) }
        }
        "vst" => {
            let src_pr = get_pr(map, &args[0])?;
            let addr = cv.get(&args[1]).copied().ok_or_else(|| anyhow!("vst: addr nicht const"))?;
            VecInstr { opcode: VecOpcode::VSt, dst: None, srcs: vec![src_pr], imm: Some(addr) }
        }
        "vadd" => {
            let a = get_pr(map, &args[0])?;
            let b = get_pr(map, &args[1])?;
            let d = dst.ok_or_else(|| anyhow!("vadd needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VAdd, dst: Some(p), srcs: vec![a, b], imm: None }
        }
        "vsub" => {
            let a = get_pr(map, &args[0])?;
            let b = get_pr(map, &args[1])?;
            let d = dst.ok_or_else(|| anyhow!("vsub needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VSub, dst: Some(p), srcs: vec![a, b], imm: None }
        }
        "vzero" => {
            let d = dst.ok_or_else(|| anyhow!("vzero needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VZero, dst: Some(p), srcs: vec![], imm: None }
        }
        "vzero_acc" => {
            let d = dst.ok_or_else(|| anyhow!("vzero_acc needs dst"))?;
            let p = alloc_acc(map, na, d);
            VecInstr { opcode: VecOpcode::VZeroAcc, dst: Some(p), srcs: vec![], imm: None }
        }
        "vbroadcast_lane" => {
            let a = get_pr(map, &args[0])?;
            let k = cv.get(&args[1]).copied().ok_or_else(|| anyhow!("vbroadcast_lane: lane nicht const"))?;
            let d = dst.ok_or_else(|| anyhow!("vbroadcast_lane needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VBroadcastLane, dst: Some(p), srcs: vec![a], imm: Some(k) }
        }
        "vunroll_start" => {
            let n = cv.get(&args[0]).copied().ok_or_else(|| anyhow!("vunroll_start: count nicht const"))?;
            VecInstr { opcode: VecOpcode::VLoopBegin, dst: None, srcs: vec![], imm: Some(n) }
        }
        "vunroll_end" => {
            VecInstr { opcode: VecOpcode::VLoopEnd, dst: None, srcs: vec![], imm: None }
        }
        "vselect" => {
            let c = get_pr(map, &args[0])?;
            let a = get_pr(map, &args[1])?;
            let b = get_pr(map, &args[2])?;
            let d = dst.ok_or_else(|| anyhow!("vselect needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VSelect, dst: Some(p), srcs: vec![c, a, b], imm: None }
        }
        "vshuffle" => {
            let s = get_pr(map, &args[0])?;
            let k = cv.get(&args[1]).copied().ok_or_else(|| anyhow!("vshuffle: k nicht const"))?;
            let d = dst.ok_or_else(|| anyhow!("vshuffle needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VShufflePerm, dst: Some(p), srcs: vec![s], imm: Some(k) }
        }
        "vmul" => {
            let a = get_pr(map, &args[0])?;
            let b = get_pr(map, &args[1])?;
            let d = dst.ok_or_else(|| anyhow!("vmul needs dst"))?;
            let p = alloc_acc(map, na, d);
            VecInstr { opcode: VecOpcode::VMul, dst: Some(p), srcs: vec![a, b], imm: None }
        }
        "vmac" => {
            let a_acc = get_pr(map, &args[0])?;
            let a = get_pr(map, &args[1])?;
            let b = get_pr(map, &args[2])?;
            let d = dst.ok_or_else(|| anyhow!("vmac needs dst"))?;
            // VMac liest+schreibt dasselbe Acc-Reg; wir pinnen dst auf acc-reg von args[0].
            map.insert(d, a_acc);
            VecInstr { opcode: VecOpcode::VMac, dst: Some(a_acc), srcs: vec![a, b], imm: None }
        }
        "vsrs" => {
            let a = get_pr(map, &args[0])?;
            let shift = cv.get(&args[1]).copied().ok_or_else(|| anyhow!("vsrs: shift nicht const"))?;
            let d = dst.ok_or_else(|| anyhow!("vsrs needs dst"))?;
            let p = alloc_vec(map, nv, d);
            VecInstr { opcode: VecOpcode::VSrs, dst: Some(p), srcs: vec![a], imm: Some(shift) }
        }
        "vreduce_sum" => {
            let a = get_pr(map, &args[0])?;
            let d = dst.ok_or_else(|| anyhow!("vreduce_sum needs dst"))?;
            let p = alloc_gp(map, ng, d);
            VecInstr { opcode: VecOpcode::VReduceSum, dst: Some(p), srcs: vec![a], imm: None }
        }
        "abs" | "min" | "max" => { return Ok(None); }
        other => return Err(anyhow!("vec-codegen: unbekanntes intrinsic {other}")),
    }))
}
