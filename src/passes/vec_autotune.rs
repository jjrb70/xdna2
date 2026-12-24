//! Vektor-Autotuner: enumeriert Unroll-Faktoren für einen Kernel-Template,
//! simuliert jede Variante im Vektor-Simulator, wählt die zyklenärmste.
//!
//! Template: Vektor-MAC-Chain in Hardware-Loop über MAC_COUNT-Iterationen,
//! unroll_factor ∈ {1, 2, 4, 8} ergibt Trip-Count = MAC_COUNT/unroll_factor.
//!
//! Für T5: Richtige Autotuner-Infrastruktur nutzt echte NPU-Zyklen via
//! XRT, nicht Simulator-Approximation. Dies ist der Simulator-Pfad.

use crate::target::vec::{simulate_vec, vloop_begin, vloop_end, vmac, vreduce_sum, vsplat, vsrs, vzero_acc, VecMem};
use crate::target::{PReg, RegClass};

#[derive(Debug, Clone)]
pub struct TuneConfig {
    pub mac_count: i32,
    pub unroll_factors: Vec<i32>,
}

impl Default for TuneConfig {
    fn default() -> Self {
        Self { mac_count: 32, unroll_factors: vec![1, 2, 4, 8, 16, 32] }
    }
}

#[derive(Debug, Clone)]
pub struct TuneResult {
    pub unroll_factor: i32,
    pub trip_count: i32,
    pub cycles: u32,
    pub reduce_sum: i64,
}

/// Erzeugt + simuliert einen Kernel mit gegebenem Unroll-Faktor.
pub fn run_variant(mac_count: i32, unroll: i32) -> Option<TuneResult> {
    if mac_count % unroll != 0 { return None; }
    let trip = mac_count / unroll;
    let mut prog = Vec::new();
    prog.push(vzero_acc(0));
    prog.push(vsplat(0, 2));
    prog.push(vsplat(1, 3));
    prog.push(vloop_begin(trip));
    for _ in 0..unroll {
        prog.push(vmac(0, 0, 1));
    }
    prog.push(vloop_end());
    prog.push(vsrs(2, 0, 0));
    let out = PReg { class: RegClass::GP, idx: 0 };
    prog.push(vreduce_sum(out, 2));

    let mut mem = VecMem::new(4096);
    let (regs, cycles) = simulate_vec(&prog, &mut mem);
    let r = regs.scalars.get(&out).copied().unwrap_or(0);
    Some(TuneResult { unroll_factor: unroll, trip_count: trip, cycles, reduce_sum: r })
}

/// Enumeriert alle Konfigurationen, gibt alle Ergebnisse + Sieger zurück.
pub fn tune(cfg: &TuneConfig) -> (Vec<TuneResult>, Option<TuneResult>) {
    let mut results = Vec::new();
    for &u in &cfg.unroll_factors {
        if let Some(r) = run_variant(cfg.mac_count, u) {
            results.push(r);
        }
    }
    let winner = results.iter().min_by_key(|r| r.cycles).cloned();
    (results, winner)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tuner_picks_min_cycles() {
        let cfg = TuneConfig::default();
        let (results, winner) = tune(&cfg);
        assert!(!results.is_empty());
        let w = winner.expect("winner");
        for r in &results {
            assert!(r.cycles >= w.cycles, "winner sollte min sein");
            // Alle Varianten müssen dasselbe Rechenresultat haben (korrektes Tuning).
            assert_eq!(r.reduce_sum, w.reduce_sum, "unroll-factor {} verändert Semantik!", r.unroll_factor);
        }
    }

    #[test]
    fn mac_count_must_be_divisible() {
        assert!(run_variant(10, 3).is_none());
        assert!(run_variant(12, 3).is_some());
    }
}
