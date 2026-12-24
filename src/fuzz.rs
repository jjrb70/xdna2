//! Zufallsprogramm-Generator für Fuzz-Differentialtests.
//!
//! Generiert syntaktisch gültige aiec-C-Programme deterministisch
//! aus einem Seed. Diese werden mit und ohne Optimierungen durch
//! den Interpreter laufen gelassen; jede Abweichung ist ein Compiler-Bug.

use std::num::Wrapping;

pub struct Rng(Wrapping<u32>);

impl Rng {
    pub fn new(seed: u32) -> Self { Rng(Wrapping(seed.max(1))) }
    pub fn next_u32(&mut self) -> u32 {
        self.0 = self.0 * Wrapping(1664525) + Wrapping(1013904223);
        self.0.0
    }
    pub fn next_in(&mut self, lo: u32, hi: u32) -> u32 {
        lo + self.next_u32() % (hi - lo + 1)
    }
    pub fn next_i32_small(&mut self) -> i32 {
        (self.next_in(0, 100) as i32) - 50
    }
    pub fn pick<'a, T>(&mut self, xs: &'a [T]) -> &'a T {
        &xs[self.next_in(0, xs.len() as u32 - 1) as usize]
    }
}

/// Generiert ein Programm mit `n_stmts` Anweisungen, das eine i32 zurückgibt.
pub fn gen_program(seed: u32, n_stmts: u32) -> String {
    let mut rng = Rng::new(seed);
    let mut src = String::from("int32 f(int32 a, int32 b, int32 c) {\n");
    // Variablen: a, b, c (Params), plus v0..vN.
    let mut var_count = 0u32;
    let var_name = |i: u32| format!("v{i}");
    let vars: Vec<String> = vec!["a".into(), "b".into(), "c".into()];
    let mut live: Vec<String> = vars.clone();

    for _ in 0..n_stmts {
        let name = var_name(var_count);
        var_count += 1;
        let e = gen_expr(&mut rng, &live, 2);
        src.push_str(&format!("    int32 {name} = {e};\n"));
        live.push(name);
    }
    let ret = rng.pick(&live).clone();
    src.push_str(&format!("    return {ret};\n}}\n"));
    src
}

fn gen_expr(rng: &mut Rng, live: &[String], depth: u32) -> String {
    if depth == 0 || rng.next_in(0, 3) == 0 {
        // Atom
        if rng.next_in(0, 1) == 0 {
            let c = rng.next_i32_small();
            return c.to_string();
        } else {
            return rng.pick(live).clone();
        }
    }
    let ops = ["+", "-", "*"];
    let op = rng.pick(&ops);
    let l = gen_expr(rng, live, depth - 1);
    let r = gen_expr(rng, live, depth - 1);
    format!("({l} {op} {r})")
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ast, ir, lexer, passes};
    use crate::ir::interp;

    fn compile(src: &str) -> ir::Module {
        let toks = lexer::tokenize(src).expect(src);
        let prog = ast::parse(&toks).expect(src);
        ir::lower(&prog).expect(src)
    }

    #[test]
    fn fuzz_opt_preserves_semantics() {
        for seed in 1u32..=40 {
            let src = gen_program(seed, 6);
            let m0 = compile(&src);
            let mut m1 = m0.clone();
            passes::run_default_pipeline(&mut m1).unwrap_or_else(|e| panic!("opt failed on seed {seed}: {e}\nsrc:\n{src}"));
            for args in &[[1i64, 2, 3], [-5, 10, -3], [0, 0, 0], [100, -100, 50]] {
                let r0 = interp::run(&m0, "f", args).unwrap_or(0);
                let r1 = interp::run(&m1, "f", args).unwrap_or(0);
                assert_eq!(r0, r1, "seed={seed} args={args:?}\nsrc:\n{src}");
            }
        }
    }
}
