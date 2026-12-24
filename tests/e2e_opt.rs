//! End-to-End Tests für den erweiterten Pass-Katalog.

use aiec::{ast, ir, lexer, passes};
use aiec::ir::interp;

fn compile(src: &str) -> ir::Module {
    let toks = lexer::tokenize(src).unwrap();
    let prog = ast::parse(&toks).unwrap();
    ir::lower(&prog).unwrap()
}

#[test]
fn const_fold_evaluates_constant_arithmetic() {
    use aiec::ir::Instr;
    let src = "int32 f() { int32 a = 3; int32 b = 4; int32 c = a * b + 2; return c; }";
    let mut m = compile(src);
    passes::run_default_pipeline(&mut m).unwrap();
    // Nach const-fold + dce: nur noch Ret + ein Const mit Wert 14.
    let f = &m.functions[0];
    let has_14 = f.blocks.iter().any(|b| b.instrs.iter()
        .any(|i| matches!(i, Instr::Const { value: 14, .. })));
    assert!(has_14, "erwarte Const 14 nach const-fold");
}

#[test]
fn strength_reduction_chain() {
    let src = "int32 f() { int32 x = 5; int32 a = x * 8; return a; }";
    let m0 = compile(src);
    let mut m1 = compile(src);
    passes::run_default_pipeline(&mut m1).unwrap();
    assert_eq!(interp::run(&m0, "f", &[]).unwrap(), interp::run(&m1, "f", &[]).unwrap());
    assert_eq!(interp::run(&m1, "f", &[]).unwrap(), 40);
}

#[test]
fn copy_prop_eliminates_copies() {
    use aiec::ir::Instr;
    let src = "int32 f(int32 x) { int32 r = 0; if (x) { r = 1; } else { r = 2; } return r; }";
    let mut m = compile(src);
    passes::run_default_pipeline(&mut m).unwrap();
    let f = &m.functions[0];
    let copies = f.blocks.iter()
        .flat_map(|b| b.instrs.iter())
        .filter(|i| matches!(i, Instr::Copy { .. }))
        .count();
    assert_eq!(copies, 0, "copy-prop sollte alle Copies entfernen");
    // Semantik bleibt:
    assert_eq!(interp::run(&m, "f", &[1]).unwrap(), 1);
    assert_eq!(interp::run(&m, "f", &[0]).unwrap(), 2);
}

#[test]
fn benchmark_programs_all_compile() {
    for name in ["const_math", "dead_code", "strength_red", "triangle_sum", "polynomial"] {
        let path = format!("benchmarks/{name}.aiec");
        let src = std::fs::read_to_string(&path).expect(&path);
        let mut m = compile(&src);
        passes::run_default_pipeline(&mut m).expect(name);
        // Interp unoptimierte und optimierte Version müssen gleiches liefern.
        let m0 = compile(&src);
        let r0 = interp::run(&m0, "f", &[]).unwrap();
        let r1 = interp::run(&m, "f", &[]).unwrap();
        assert_eq!(r0, r1, "benchmark {name}: opt veraendert Semantik");
    }
}

#[test]
fn fuzzer_generates_valid_programs() {
    for seed in 1..=20 {
        let src = aiec::fuzz::gen_program(seed, 5);
        let m = compile(&src);
        passes::run_default_pipeline(&mut m.clone()).unwrap_or_else(|e| panic!("seed {seed}: {e}"));
    }
}
