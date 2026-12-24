//! End-to-End für CFG, Rewrites und Autotuner.

use aiec::ir::{interp, verify};
use aiec::passes::{autotune, Pass};
use aiec::{ast, ir, lexer};

fn compile(src: &str) -> ir::Module {
    let toks = lexer::tokenize(src).unwrap();
    let prog = ast::parse(&toks).unwrap();
    let m = ir::lower(&prog).unwrap();
    verify::verify_module(&m).unwrap();
    m
}

#[test]
fn if_else_interprets_correctly() {
    let src = "int32 pick(int32 c, int32 a, int32 b) { \
                   int32 r = 0; \
                   if (c) { r = a; } else { r = b; } \
                   return r; \
               }";
    let m = compile(src);
    assert_eq!(interp::run(&m, "pick", &[1, 10, 20]).unwrap(), 10);
    assert_eq!(interp::run(&m, "pick", &[0, 10, 20]).unwrap(), 20);
}

#[test]
fn while_loop_counts() {
    let src = "int32 sum(int32 n) { \
                   int32 s = 0; \
                   while (n) { s = s + n; n = n - 1; } \
                   return s; \
               }";
    let m = compile(src);
    for n in [0, 1, 5, 10, 100] {
        let expected: i64 = (1..=n).sum();
        assert_eq!(interp::run(&m, "sum", &[n]).unwrap(), expected);
    }
}

#[test]
fn egraph_optimizes_mul_by_two_to_shl() {
    use aiec::ir::Instr;
    let src = "int32 f(int32 x) { int32 y = x * 2; return y; }";
    let mut m = compile(src);
    aiec::passes::run_default_pipeline(&mut m).unwrap();
    let f = &m.functions[0];
    let has_mul = f.blocks.iter().any(|b| b.instrs.iter()
        .any(|i| matches!(i, Instr::BinOp { op: ast::BinOp::Mul, .. })));
    let has_shl = f.blocks.iter().any(|b| b.instrs.iter()
        .any(|i| matches!(i, Instr::BinOp { op: ast::BinOp::Shl, .. })));
    assert!(has_shl, "E-Graph sollte Shl eingefügt haben");
    assert!(!has_mul, "Mul sollte durch Shl ersetzt sein");
    assert_eq!(interp::run(&m, "f", &[13]).unwrap(), 26);
}

#[test]
fn optimizer_preserves_semantics_across_cfg() {
    let src = "int32 f(int32 n) { \
                   int32 s = 0; \
                   while (n) { s = s + n * 2; n = n - 1; } \
                   return s; \
               }";
    let mut m = compile(src);
    let before = interp::run(&m, "f", &[7]).unwrap();
    aiec::passes::run_default_pipeline(&mut m).unwrap();
    let after = interp::run(&m, "f", &[7]).unwrap();
    assert_eq!(before, after);
}

#[test]
fn dce_removes_unused_const() {
    use aiec::ir::Instr;
    let src = "int32 f(int32 x) { int32 unused = 42; return x; }";
    let mut m = compile(src);
    <aiec::passes::DeadInstrElim as Pass>::run(&mut aiec::passes::DeadInstrElim, &mut m).unwrap();
    let f = &m.functions[0];
    let has_42 = f.blocks.iter().any(|b| b.instrs.iter()
        .any(|i| matches!(i, Instr::Const { value: 42, .. })));
    assert!(!has_42, "DCE sollte unused const entfernen");
}

#[test]
fn autotuner_finds_correct_variant() {
    let src = "int32 f() { int32 x = 7; int32 y = x * 2 + 0; return y; }";
    let m = compile(src);
    let results = autotune::tune_function(&m, "f", &[]).unwrap();
    let correct_count = results.iter().filter(|r| r.correctness).count();
    assert_eq!(correct_count, results.len(), "alle Varianten korrekt");
    assert!(autotune::best(&results).is_some());
}
