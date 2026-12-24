//! End-to-End-Tests der Compiler-Pipeline (T2).

use aiec::{ast, codegen, ir, lexer};
use aiec::ir::{interp, verify};
use aiec::target::{schedule::verify_schedule, sim};

fn compile_module(src: &str) -> ir::Module {
    let toks = lexer::tokenize(src).unwrap();
    let prog = ast::parse(&toks).unwrap();
    let m = ir::lower(&prog).unwrap();
    verify::verify_module(&m).unwrap();
    m
}

#[test]
fn constant_arithmetic_end_to_end() {
    let src = "int32 f() { return 3 * 2 + 1; }";
    let m = compile_module(src);
    assert_eq!(interp::run(&m, "f", &[]).unwrap(), 7);

    let f = &m.functions[0];
    let (_, bundles) = codegen::codegen_function(f).unwrap();
    verify_schedule(&bundles).expect("hazard-legal");
    let _ = sim::simulate(&bundles);
}

#[test]
fn rewrites_property_test_suite() {
    for rw in aiec::ir::rewrites::catalog() {
        rw.property_test(4096).unwrap_or_else(|e| panic!("{e}"));
    }
}
