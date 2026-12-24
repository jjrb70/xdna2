use aiec::codegen::vec_regalloc::spill_rewrite;
use aiec::target::vec::{simulate_vec, VecMem, vadd, vreduce_sum, vsplat, VecOpcode};
use aiec::target::{PReg, RegClass};

fn main() {
    // 10 lebendige Vektoren, ein Vec-Pool nur 4 phys-Regs.
    let mut prog = Vec::new();
    for i in 0..10 { prog.push(vsplat(i, (i as i32 + 1) * 10)); }
    prog.push(vadd(10, 0, 9));
    prog.push(vadd(11, 1, 8));
    prog.push(vadd(12, 2, 7));
    prog.push(vadd(13, 3, 6));
    prog.push(vadd(14, 4, 5));
    prog.push(vadd(15, 10, 14));
    prog.push(vreduce_sum(PReg { class: RegClass::GP, idx: 0 }, 15));

    println!("=== Original: {} Instrs, braucht 16 Vec-Regs ===", prog.len());
    for (max, label) in [(16, "unbegrenzt"), (8, "pool=8"), (4, "pool=4")] {
        let (out, stats) = spill_rewrite(&prog, max);
        let n_stores = out.iter().filter(|i| matches!(i.opcode, VecOpcode::VSpillStore)).count();
        let n_loads = out.iter().filter(|i| matches!(i.opcode, VecOpcode::VSpillLoad)).count();
        let mut mem = VecMem::new(65536);
        let (regs, cycles) = simulate_vec(&out, &mut mem);
        let r = regs.scalars.get(&PReg { class: RegClass::GP, idx: 0 }).copied().unwrap_or(0);
        println!("  {label:>12}  →  {} Instrs ({}+{} spill-io)  max_live={}  cycles={}  result={}",
            out.len(), n_stores, n_loads, stats.max_live, cycles, r);
    }
}
