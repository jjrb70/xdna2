//! Vektor-Register-Allokator mit Spill (T5).
//!
//! Zwei-Pass-Verfahren:
//!   Pass 1: Live-Range-Analyse pro VReg (first_def_idx .. last_use_idx) in
//!           der linearen Reihenfolge der Vektor-Intrinsic-Aufrufe.
//!   Pass 2: Walk durch die lineare Reihenfolge. Pro Definition:
//!     - Wenn im aktuellen Register-Pool ein PReg frei: nutze es.
//!     - Sonst: wähle aktives VReg mit entferntester Verwendung (furthest-first,
//!       "Belady-ähnlich"), spille es (`VSpillStore`), gib sein PReg frei.
//!     - Wenn eine Verwendung auftritt, aber der zuständige VReg bereits
//!       gespilled wurde: lade ihn zurück (`VSpillLoad`), eventuell erneut
//!       mit Spill-und-Load-Dance.
//!
//! Scope: nur Vec-Klasse. Acc/GP haben separate Pools und selten Druck.

use std::collections::HashMap;

use crate::target::vec::{vspill_load, vspill_store, VecInstr};
use crate::target::{PReg, RegClass};

/// Phase 1: lineare Instr-Liste → Live-Range pro Vec-PReg.
/// Rückgabe: für jede Position: Set der an dieser Position zuletzt-verwendeten Regs.
pub fn compute_last_uses(instrs: &[VecInstr]) -> HashMap<u8, usize> {
    let mut last_use: HashMap<u8, usize> = HashMap::new();
    for (i, ins) in instrs.iter().enumerate() {
        for src in &ins.srcs {
            if src.class == RegClass::Vec {
                last_use.insert(src.idx, i);
            }
        }
    }
    last_use
}

/// Allokator-Statistik.
#[derive(Debug, Default)]
pub struct AllocStats {
    pub spills: usize,
    pub reloads: usize,
    pub max_live: usize,
}

/// Führt Spill-Aware-Rewriting durch: nimmt eine "virtuelle" Instr-Liste
/// (die bereits in Vec-Idx-Space liegt, aber potenziell mehr unique Idx hat
/// als Phys-Regs), remappt auf `max_phys_vec` physikalische Register,
/// insertiert VSpillStore/VSpillLoad falls nötig.
pub fn spill_rewrite(instrs: &[VecInstr], max_phys_vec: u8) -> (Vec<VecInstr>, AllocStats) {
    let last_use = compute_last_uses(instrs);
    // active: virt_idx → phys_idx (PReg.idx)
    let mut active: HashMap<u8, u8> = HashMap::new();
    // phys_free: pool verfügbarer phys-idx
    let mut phys_free: Vec<u8> = (0..max_phys_vec).rev().collect();
    // slot_of: virt_idx → spill_slot (falls gespilled)
    let mut slot_of: HashMap<u8, i32> = HashMap::new();
    let mut next_slot: i32 = 0;
    let mut out: Vec<VecInstr> = Vec::with_capacity(instrs.len() + 16);
    let mut stats = AllocStats::default();

    let remap_src = |p: PReg, active: &HashMap<u8, u8>| -> PReg {
        if p.class != RegClass::Vec { return p; }
        if let Some(&ph) = active.get(&p.idx) {
            return PReg { class: RegClass::Vec, idx: ph };
        }
        p
    };

    for (i, ins) in instrs.iter().enumerate() {
        // SRCs: wenn Vec-Src und nicht-aktiv aber gespilled, reload.
        let mut srcs: Vec<PReg> = Vec::with_capacity(ins.srcs.len());
        for src in &ins.srcs {
            if src.class == RegClass::Vec && !active.contains_key(&src.idx) {
                if let Some(&slot) = slot_of.get(&src.idx) {
                    // Need a phys reg for reload.
                    let ph = if let Some(p) = phys_free.pop() { p }
                        else {
                            // Evict furthest-use active.
                            let evict = choose_evict(&active, &last_use, i).expect("alloc pool nonempty");
                            let evict_ph = active.remove(&evict).unwrap();
                            let sl = *slot_of.entry(evict).or_insert_with(|| { let s = next_slot; next_slot += 1; s });
                            out.push(vspill_store(sl, evict_ph));
                            stats.spills += 1;
                            evict_ph
                        };
                    out.push(vspill_load(slot, ph));
                    stats.reloads += 1;
                    active.insert(src.idx, ph);
                    srcs.push(PReg { class: RegClass::Vec, idx: ph });
                    continue;
                }
            }
            srcs.push(remap_src(*src, &active));
        }

        // DST: wenn Vec-Dst, alloc phys oder reuse dead-src-phys.
        let dst = if let Some(d) = ins.dst {
            if d.class == RegClass::Vec {
                let ph = if let Some(p) = phys_free.pop() { p }
                    else {
                        let evict = choose_evict(&active, &last_use, i).expect("pool nonempty");
                        let evict_ph = active.remove(&evict).unwrap();
                        let sl = *slot_of.entry(evict).or_insert_with(|| { let s = next_slot; next_slot += 1; s });
                        out.push(vspill_store(sl, evict_ph));
                        stats.spills += 1;
                        evict_ph
                    };
                active.insert(d.idx, ph);
                Some(PReg { class: RegClass::Vec, idx: ph })
            } else { Some(d) }
        } else { None };

        out.push(VecInstr { opcode: ins.opcode.clone(), dst, srcs, imm: ins.imm });

        // Release phys regs whose virt reg has seen its last use at i.
        let to_release: Vec<u8> = ins.srcs.iter().chain(ins.dst.iter())
            .filter(|p| p.class == RegClass::Vec)
            .filter_map(|p| last_use.get(&p.idx).and_then(|&lu| if lu == i { Some(p.idx) } else { None }))
            .collect();
        for virt in to_release {
            if let Some(ph) = active.remove(&virt) {
                phys_free.push(ph);
            }
        }

        stats.max_live = stats.max_live.max(active.len());
    }

    (out, stats)
}

fn choose_evict(
    active: &HashMap<u8, u8>,
    last_use: &HashMap<u8, usize>,
    current_pos: usize,
) -> Option<u8> {
    active.keys()
        .max_by_key(|&&v| last_use.get(&v).copied().unwrap_or(current_pos))
        .copied()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::target::vec::{simulate_vec, VecMem, vadd, vreduce_sum, vsplat};

    fn preg_vec(i: u8) -> PReg { PReg { class: RegClass::Vec, idx: i } }

    #[test]
    fn no_spill_when_under_pressure() {
        let prog = vec![vsplat(0, 1), vsplat(1, 2), vadd(2, 0, 1)];
        let (out, stats) = spill_rewrite(&prog, 8);
        assert_eq!(out.len(), 3, "keine zusätzlichen Spills");
        assert_eq!(stats.spills, 0);
        assert_eq!(stats.reloads, 0);
    }

    #[test]
    fn spill_triggers_when_pool_too_small() {
        // 5 vsplats, pool=4: muss spillen beim 5. Dann vadd nutzt zwei früh.
        let prog = vec![
            vsplat(0, 10), vsplat(1, 20), vsplat(2, 30), vsplat(3, 40),
            vsplat(4, 50),
            vadd(5, 0, 1), vadd(6, 2, 3), vadd(7, 4, 5),
            vreduce_sum(PReg { class: RegClass::GP, idx: 0 }, 7),
        ];
        let (out, stats) = spill_rewrite(&prog, 4);
        assert!(stats.spills > 0, "sollte spillen bei pool=4");
        assert!(stats.reloads > 0);
        // Simulation sollte trotzdem sinnvoll laufen (keine Panics).
        let mut mem = VecMem::new(65536);
        let (_regs, cycles) = simulate_vec(&out, &mut mem);
        assert!(cycles > 0);
    }

    #[test]
    fn remapped_pregs_stay_in_bounds() {
        let mut prog = Vec::new();
        for i in 0..12 { prog.push(vsplat(i, i as i32)); }
        prog.push(vadd(0, 0, 11));
        let (out, _stats) = spill_rewrite(&prog, 4);
        for ins in &out {
            if let Some(d) = ins.dst {
                if d.class == RegClass::Vec {
                    assert!(d.idx < 4, "dst phys idx {} out of bounds", d.idx);
                }
            }
            for s in &ins.srcs {
                if s.class == RegClass::Vec {
                    assert!(s.idx < 4, "src phys idx {} out of bounds", s.idx);
                }
            }
        }
    }

    #[test]
    fn unused_return_preg() {
        // Dummy test für preg_vec helper
        assert_eq!(preg_vec(3).idx, 3);
    }
}
