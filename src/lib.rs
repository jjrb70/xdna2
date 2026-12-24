//! aiec — AIE2-Compiler.

pub mod ast;
pub mod codegen;
pub mod fuzz;
pub mod ir;
pub mod lexer;
pub mod passes;
pub mod target;

pub const VERSION: &str = env!("CARGO_PKG_VERSION");
