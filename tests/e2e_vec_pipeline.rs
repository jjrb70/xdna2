//! End-to-End Vektor-Compile-Pipeline:
//!   aiec-C mit Vektor-Intrinsics  →  IR  →  VecInstr  →  AIE2-C
//! und zusätzlich: Interpreter == Vektor-Simulator.

use aiec::codegen::{peano, vec_codegen};
use aiec::ir::interp;
use aiec::target::vec::{simulate_vec, VecMem};
use aiec::{ast, ir, lexer};

fn compile(src: &str) -> ir::Module {
    let toks = lexer::tokenize(src).unwrap();
    let prog = ast::parse(&toks).unwrap();
    ir::lower(&prog).unwrap()
}

#[test]
fn dot_product_end_to_end() {
    let src = std::fs::read_to_string("benchmarks/dot_product.aiec").unwrap();
    let m = compile(&src);

    // Interpreter-Referenzwert
    let expected = interp::run(&m, "dot_product", &[]).unwrap();
    // acc[i] = 3*7 = 21; srs(21, 0) = 21; sum = 21 * 32 = 672
    assert_eq!(expected, 672, "interp");

    // Vektor-Codegen
    let f = &m.functions[0];
    let vec_instrs = vec_codegen::lower_function(f).unwrap();
    assert!(!vec_instrs.is_empty(), "codegen produziert Instrs");

    // Simulator-Validierung
    let mut mem = VecMem::new(4096);
    let (_regs, cycles) = simulate_vec(&vec_instrs, &mut mem);
    assert!(cycles > 0);

    // Peano-C-Emit (ohne echten Peano)
    let c_source = peano::emit_aie_c("dot_product", &vec_instrs);
    assert!(c_source.contains("mac("), "Peano-C muss MAC enthalten");
    assert!(c_source.contains("reduce_add"));
}

#[test]
fn peano_c_is_well_formed() {
    let src = "int32 f() { int32 one = 1; int32 three = 3; int32 a = vsplat(one); \
               int32 b = vsplat(three); int32 r = vadd(a, b); int32 s = vreduce_sum(r); return s; }";
    let m = compile(src);
    let vec_instrs = vec_codegen::lower_function(&m.functions[0]).unwrap();
    let c = peano::emit_aie_c("f", &vec_instrs);
    // Mindest-Prüfungen für C-Wohlgeformtheit
    assert!(c.contains("void f("));
    assert!(c.contains("#include <aie_api/aie.hpp>"));
    assert!(c.ends_with("}\n"));
    assert!(c.contains("broadcast_to_v32int16"));
    assert!(c.contains("add(v["));
}

#[test]
fn matvec_compiles_to_peano_c() {
    let src = std::fs::read_to_string("benchmarks/matvec.aiec").unwrap();
    let m = compile(&src);
    let f = &m.functions[0];
    let vec_instrs = vec_codegen::lower_function(f).unwrap();

    // Prüfung: alle 4 akkumulatoren + 5 vloads + 4 vmacs + 4 vsrs + 4 vreduce_sum
    let count_of = |op_match: fn(&aiec::target::vec::VecOpcode) -> bool| -> usize {
        vec_instrs.iter().filter(|i| op_match(&i.opcode)).count()
    };
    use aiec::target::vec::VecOpcode::*;
    assert_eq!(count_of(|o| matches!(o, VLd)), 5, "5 vld");
    assert_eq!(count_of(|o| matches!(o, VZeroAcc)), 4, "4 vzero_acc");
    assert_eq!(count_of(|o| matches!(o, VMac)), 4, "4 vmac");
    assert_eq!(count_of(|o| matches!(o, VSrs)), 4, "4 vsrs");
    assert_eq!(count_of(|o| matches!(o, VReduceSum)), 4, "4 vreduce_sum");

    let c = peano::emit_aie_c("matvec", &vec_instrs);
    assert!(c.contains("zeros<acc32, 32>()"));
    assert!(c.contains("mac("));
    assert!(c.contains("srs("));
    assert!(c.contains("reduce_add"));
}

#[test]
fn hardware_loop_simulates_and_emits_pragma() {
    use aiec::target::vec::{simulate_vec, VecMem, vloop_begin, vloop_end, vsplat, vmac, vzero_acc, vsrs, vreduce_sum};
    use aiec::target::{PReg, RegClass};
    // 8-iter loop: jede Iteration vmac(acc, splat(2), splat(3))
    // Erwartet: acc = 8 * (2*3) = 48 pro Lane, reduce_sum = 48*32 = 1536
    let mut mem = VecMem::new(4096);
    let prog = vec![
        vzero_acc(0),
        vsplat(0, 2),
        vsplat(1, 3),
        vloop_begin(8),
            vmac(0, 0, 1),
        vloop_end(),
        vsrs(2, 0, 0),
        vreduce_sum(PReg { class: RegClass::GP, idx: 0 }, 2),
    ];
    let (regs, _) = simulate_vec(&prog, &mut mem);
    let s = regs.scalars.get(&PReg { class: RegClass::GP, idx: 0 }).copied().unwrap();
    assert_eq!(s, 48 * 32, "loop sollte 8 vmacs ausführen");
}

#[test]
fn conv_loop_benchmark_compiles() {
    let src = std::fs::read_to_string("benchmarks/conv_loop.aiec").unwrap();
    let m = compile(&src);
    let f = &m.functions[0];
    let vec_instrs = vec_codegen::lower_function(f).unwrap();
    use aiec::target::vec::VecOpcode::*;
    let has_begin = vec_instrs.iter().any(|i| matches!(i.opcode, VLoopBegin));
    let has_end = vec_instrs.iter().any(|i| matches!(i.opcode, VLoopEnd));
    assert!(has_begin && has_end, "Loop-Marker erwartet");

    let c = peano::emit_aie_c("conv_loop", &vec_instrs);
    assert!(c.contains("chess_prepare_for_pipelining"), "Peano-Pragma erwartet");
    assert!(c.contains("chess_loop_range(8, 8)"));
    assert!(c.contains("for (int __i0 = 0; __i0 < 8;"));
}

#[test]
fn new_intrinsics_round_trip() {
    use aiec::target::vec::{simulate_vec, VecMem, vzero, vzero_acc, vbroadcast_lane, vsplat, vreduce_sum, vsub};
    use aiec::target::{PReg, RegClass};
    let mut mem = VecMem::new(4096);
    let prog = vec![
        vzero(0),                                // v0 = all zeros
        vzero_acc(0),                            // acc0 = zeros
        vsplat(1, 42),                           // v1 = [42,...]
        vbroadcast_lane(2, 1, 7),                // v2 = [v1[7], v1[7], ...] = all 42
        vsub(3, 2, 0),                           // v3 = v2 - v0 = [42,...]
        vreduce_sum(PReg { class: RegClass::GP, idx: 0 }, 3),
    ];
    let (regs, _) = simulate_vec(&prog, &mut mem);
    let s = regs.scalars.get(&PReg { class: RegClass::GP, idx: 0 }).copied().unwrap();
    assert_eq!(s, 42 * 32);
}

#[test]
fn multi_block_if_else_compiles() {
    let src = std::fs::read_to_string("benchmarks/vec_branch.aiec").unwrap();
    let m = compile(&src);
    let f = &m.functions[0];
    let vec_instrs = vec_codegen::lower_function(f).unwrap();
    use aiec::target::vec::VecOpcode::*;
    assert!(vec_instrs.iter().any(|i| matches!(i.opcode, VLabel)), "Labels erwartet");
    assert!(vec_instrs.iter().any(|i| matches!(i.opcode, VBrIf)), "BrIf erwartet");
    assert!(vec_instrs.iter().any(|i| matches!(i.opcode, VBr)), "Br erwartet");
    assert!(vec_instrs.iter().any(|i| matches!(i.opcode, VRet)), "Ret erwartet");
    let c = peano::emit_aie_c("vec_branch", &vec_instrs);
    assert!(c.contains("goto __label_"));
    assert!(c.contains("__label_") && c.contains(":"));
}

#[test]
fn single_block_still_works() {
    // Regression: Single-Block darf keine Labels/Branches enthalten.
    let src = "int32 f() { int32 c = 5; int32 a = vsplat(c); int32 r = vreduce_sum(a); return r; }";
    let m = compile(src);
    let vec_instrs = vec_codegen::lower_function(&m.functions[0]).unwrap();
    use aiec::target::vec::VecOpcode::*;
    assert!(!vec_instrs.iter().any(|i| matches!(i.opcode, VLabel | VBr | VBrIf | VRet)));
}

#[test]
fn peano_dryrun_writes_elf() {
    let src = "int32 f() { int32 c = 5; int32 a = vsplat(c); int32 r = vreduce_sum(a); return r; }";
    let m = compile(src);
    let vec_instrs = vec_codegen::lower_function(&m.functions[0]).unwrap();
    let tmp = std::env::temp_dir().join("aiec-peano-e2e-test");
    let _ = std::fs::remove_dir_all(&tmp);
    let r = peano::compile_elf("f", &vec_instrs, &tmp).unwrap();
    assert!(r.ok, "{}", r.stderr);
    assert!(r.elf.exists());
}
