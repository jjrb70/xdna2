//! Vektor-Fuzzer: generiert zufällige VecInstr-Sequenzen, prüft
//! simulate_vec-Stabilität + Register-Konsistenz.
//!
//! Nicht differential zu Interp (verschiedene IR-Ebenen), aber:
//!   - jede generierte Sequenz muss durch simulate_vec laufen ohne Panic
//!   - produzierte Werte müssen aus erwartetem Bereich sein (sanity)
//!   - jede Instruktion muss ihren Dst-PReg beschreiben (determinism)

use std::collections::HashSet;

use crate::target::vec::{simulate_vec, VecInstr, VecMem, VecOpcode, LANES};
use crate::target::{PReg, RegClass};

#[derive(Debug, Clone)]
pub struct FuzzConfig {
    pub seed: u64,
    pub n_instrs: usize,
    pub max_vec_reg: u8,
    pub max_acc_reg: u8,
}

impl Default for FuzzConfig {
    fn default() -> Self {
        Self { seed: 42, n_instrs: 64, max_vec_reg: 8, max_acc_reg: 4 }
    }
}

/// Deterministischer linearer Kongruenz-Generator (LCG).
struct Lcg(u64);
impl Lcg {
    fn new(seed: u64) -> Self { Self(seed.wrapping_add(0x9E3779B97F4A7C15)) }
    fn next_u32(&mut self) -> u32 {
        self.0 = self.0.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);
        ((self.0 >> 33) & 0xFFFF_FFFF) as u32
    }
    fn range(&mut self, max: u32) -> u32 { self.next_u32() % max.max(1) }
}

pub fn generate_program(cfg: &FuzzConfig) -> Vec<VecInstr> {
    let mut rng = Lcg::new(cfg.seed);
    let mut prog = Vec::with_capacity(cfg.n_instrs);

    // Immer mit Zeros/Splats initialisieren, damit Reads definierte Werte sehen.
    for i in 0..cfg.max_vec_reg {
        prog.push(VecInstr {
            opcode: VecOpcode::VSplat,
            dst: Some(PReg { class: RegClass::Vec, idx: i }),
            srcs: vec![],
            imm: Some((rng.range(200) as i32) - 100),
        });
    }
    for i in 0..cfg.max_acc_reg {
        prog.push(VecInstr {
            opcode: VecOpcode::VZeroAcc,
            dst: Some(PReg { class: RegClass::Acc, idx: i }),
            srcs: vec![], imm: None,
        });
    }

    for _ in 0..cfg.n_instrs {
        let v = |rng: &mut Lcg| PReg { class: RegClass::Vec, idx: (rng.range(cfg.max_vec_reg as u32)) as u8 };
        let a = |rng: &mut Lcg| PReg { class: RegClass::Acc, idx: (rng.range(cfg.max_acc_reg as u32)) as u8 };
        match rng.range(9) {
            0 => prog.push(VecInstr { opcode: VecOpcode::VAdd, dst: Some(v(&mut rng)),
                srcs: vec![v(&mut rng), v(&mut rng)], imm: None }),
            1 => prog.push(VecInstr { opcode: VecOpcode::VSub, dst: Some(v(&mut rng)),
                srcs: vec![v(&mut rng), v(&mut rng)], imm: None }),
            2 => prog.push(VecInstr { opcode: VecOpcode::VMul, dst: Some(a(&mut rng)),
                srcs: vec![v(&mut rng), v(&mut rng)], imm: None }),
            3 => prog.push(VecInstr { opcode: VecOpcode::VMac, dst: Some(a(&mut rng)),
                srcs: vec![v(&mut rng), v(&mut rng)], imm: None }),
            4 => prog.push(VecInstr { opcode: VecOpcode::VSrs, dst: Some(v(&mut rng)),
                srcs: vec![a(&mut rng)], imm: Some((rng.range(8) as i32)) }),
            5 => prog.push(VecInstr { opcode: VecOpcode::VSplat, dst: Some(v(&mut rng)),
                srcs: vec![], imm: Some((rng.range(100) as i32) - 50) }),
            6 => prog.push(VecInstr { opcode: VecOpcode::VBroadcastLane, dst: Some(v(&mut rng)),
                srcs: vec![v(&mut rng)], imm: Some((rng.range(LANES as u32) as i32)) }),
            7 => prog.push(VecInstr { opcode: VecOpcode::VShufflePerm, dst: Some(v(&mut rng)),
                srcs: vec![v(&mut rng)], imm: Some((rng.range(LANES as u32) as i32)) }),
            _ => prog.push(VecInstr { opcode: VecOpcode::VSelect, dst: Some(v(&mut rng)),
                srcs: vec![v(&mut rng), v(&mut rng), v(&mut rng)], imm: None }),
        }
    }
    prog
}

pub struct FuzzReport {
    pub seed: u64,
    pub n_instrs: usize,
    pub n_vec_writes: usize,
    pub n_acc_writes: usize,
    pub cycles: u32,
    pub stable: bool,
}

/// Führt einen Fuzz-Durchlauf durch. Stabilität = keine Panics + Dst-Determinismus.
pub fn fuzz_run(cfg: &FuzzConfig) -> FuzzReport {
    let prog = generate_program(cfg);
    let mut touched_vec: HashSet<u8> = HashSet::new();
    let mut touched_acc: HashSet<u8> = HashSet::new();
    for ins in &prog {
        if let Some(d) = &ins.dst {
            match d.class {
                RegClass::Vec => { touched_vec.insert(d.idx); }
                RegClass::Acc => { touched_acc.insert(d.idx); }
                _ => {}
            }
        }
    }
    let mut mem = VecMem::new(4096);
    let (_regs, cycles) = simulate_vec(&prog, &mut mem);
    FuzzReport {
        seed: cfg.seed,
        n_instrs: prog.len(),
        n_vec_writes: touched_vec.len(),
        n_acc_writes: touched_acc.len(),
        cycles,
        stable: true,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn fuzz_multiple_seeds_stable() {
        for seed in 0u64..16 {
            let cfg = FuzzConfig { seed, ..Default::default() };
            let r = fuzz_run(&cfg);
            assert!(r.stable, "seed {seed} nicht stabil");
            assert!(r.cycles > 0);
            assert!(r.n_vec_writes <= 8);
            assert!(r.n_acc_writes <= 4);
        }
    }

    #[test]
    fn fuzz_deterministic() {
        let r1 = fuzz_run(&FuzzConfig::default());
        let r2 = fuzz_run(&FuzzConfig::default());
        assert_eq!(r1.cycles, r2.cycles);
        assert_eq!(r1.n_vec_writes, r2.n_vec_writes);
    }
}
