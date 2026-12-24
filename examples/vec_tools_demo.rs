use aiec::passes::vec_autotune::{tune, TuneConfig};
use aiec::passes::vec_fuzz::{fuzz_run, FuzzConfig};
fn main() {
    println!("=== Autotuner: MAC_COUNT=32, unroll ∈ {{1,2,4,8,16,32}} ===");
    let (results, winner) = tune(&TuneConfig::default());
    for r in &results {
        let w = winner.as_ref().map_or(false, |w| w.unroll_factor == r.unroll_factor);
        println!("  unroll={:>3}  trip={:>3}  cycles={:>4}  result={:>5}  {}",
            r.unroll_factor, r.trip_count, r.cycles, r.reduce_sum, if w {"← WINNER"} else {""});
    }
    println!();
    println!("=== Fuzzer: 8 Seeds ===");
    for seed in 0u64..8 {
        let r = fuzz_run(&FuzzConfig { seed, ..Default::default() });
        println!("  seed={}  instrs={}  vec_writes={}  acc_writes={}  cycles={}  stable={}",
            r.seed, r.n_instrs, r.n_vec_writes, r.n_acc_writes, r.cycles, r.stable);
    }
}
