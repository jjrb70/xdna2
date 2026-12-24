//! aiec CLI.

use std::fs;
use std::path::PathBuf;

use anyhow::{Context, Result};
use clap::{Parser, Subcommand};

#[derive(Parser)]
#[command(name = "aiec", version, about = "experimental AIE2 compiler")]
struct Cli { #[command(subcommand)] cmd: Cmd }

#[derive(Subcommand)]
enum Cmd {
    Parse { file: PathBuf },
    Ir { file: PathBuf },
    Compile {
        file: PathBuf,
        #[arg(short, long, default_value = "a.out.s")]
        out: PathBuf,
    },
    Info,
    Tune {
        file: PathBuf,
        #[arg(long, default_value = "main")]
        func: String,
    },
    /// Generiere ein zufälliges Programm und drucke es.
    Fuzz {
        #[arg(long, default_value = "1")]
        seed: u32,
        #[arg(long, default_value = "6")]
        stmts: u32,
    },
    /// Durchlaufe alle `benchmarks/*.aiec` und drucke Zyklen-Report.
    Bench,
    /// Vektor-Kompilation: aiec-C mit Vektor-Intrinsics → AIE2-C (für Peano).
    CompileVec {
        file: PathBuf,
        #[arg(short, long, default_value = "kernel.cc")]
        out: PathBuf,
        #[arg(long, default_value = "f")]
        func: String,
        /// Wenn gesetzt und $AIEC_PEANO_BIN existiert: baue auch ELF.
        #[arg(long)]
        elf: bool,
    },
}

fn main() -> Result<()> {
    let cli = Cli::parse();
    match cli.cmd {
        Cmd::Info => {
            println!("aiec {}", aiec::VERSION);
            println!("stage: T3");
        }
        Cmd::Parse { file } => {
            let src = fs::read_to_string(&file).with_context(|| format!("read {file:?}"))?;
            let toks = aiec::lexer::tokenize(&src)?;
            let ast = aiec::ast::parse(&toks)?;
            println!("{ast:#?}");
        }
        Cmd::Ir { file } => {
            let src = fs::read_to_string(&file)?;
            let toks = aiec::lexer::tokenize(&src)?;
            let ast = aiec::ast::parse(&toks)?;
            let ir = aiec::ir::lower(&ast)?;
            println!("{ir}");
        }
        Cmd::Compile { file, out } => {
            let src = fs::read_to_string(&file)?;
            let toks = aiec::lexer::tokenize(&src)?;
            let ast = aiec::ast::parse(&toks)?;
            let mut ir = aiec::ir::lower(&ast)?;
            aiec::passes::run_default_pipeline(&mut ir)?;
            let asm = aiec::codegen::emit_assembly(&ir)?;
            fs::write(&out, asm)?;
            println!("wrote {out:?}");
        }
        Cmd::Tune { file, func } => {
            let src = fs::read_to_string(&file)?;
            let toks = aiec::lexer::tokenize(&src)?;
            let ast = aiec::ast::parse(&toks)?;
            let ir = aiec::ir::lower(&ast)?;
            let results = aiec::passes::autotune::tune_function(&ir, &func, &[])?;
            for r in &results { println!("{r:?}"); }
            if let Some(b) = aiec::passes::autotune::best(&results) {
                println!("\nBest: cycles={} config={:?}", b.cycles, b.config);
            }
        }
        Cmd::Fuzz { seed, stmts } => {
            print!("{}", aiec::fuzz::gen_program(seed, stmts));
        }
        Cmd::Bench => run_bench()?,
        Cmd::CompileVec { file, out, func, elf } => {
            let src = fs::read_to_string(&file)?;
            let toks = aiec::lexer::tokenize(&src)?;
            let ast = aiec::ast::parse(&toks)?;
            let ir = aiec::ir::lower(&ast)?;
            let f = ir.functions.iter().find(|f| f.name == func)
                .ok_or_else(|| anyhow::anyhow!("Funktion '{func}' nicht gefunden"))?;
            let vec_instrs = aiec::codegen::vec_codegen::lower_function(f)?;
            let c = aiec::codegen::peano::emit_aie_c(&func, &vec_instrs);
            fs::write(&out, &c)?;
            println!("wrote {out:?} ({} Vektor-Instrs)", vec_instrs.len());
            if elf {
                let build_dir = out.parent().unwrap_or(std::path::Path::new(".")).to_path_buf();
                let r = aiec::codegen::peano::compile_elf(&func, &vec_instrs, &build_dir)?;
                println!("[{}] {} → {:?}", r.backend, if r.ok {"OK"} else {"FAIL"}, r.elf);
                if !r.stderr.is_empty() { eprintln!("{}", r.stderr); }
            }
        }
    }
    Ok(())
}

fn run_bench() -> Result<()> {
    use aiec::{ast, ir, lexer};
    use aiec::target::{schedule::list_schedule, sim};
    use aiec::codegen;

    let bench_dir = std::path::Path::new("benchmarks");
    if !bench_dir.exists() {
        println!("benchmarks/ fehlt");
        return Ok(());
    }
    let mut entries: Vec<_> = fs::read_dir(bench_dir)?
        .filter_map(|e| e.ok())
        .filter(|e| e.path().extension().map(|s| s == "aiec").unwrap_or(false))
        .collect();
    entries.sort_by_key(|e| e.path());

    println!("{:<30} {:>10} {:>10} {:>8}", "benchmark", "cycles_O0", "cycles_O2", "speedup");
    println!("{}", "─".repeat(64));

    for e in entries {
        let path = e.path();
        let src = fs::read_to_string(&path)?;
        let toks = lexer::tokenize(&src)?;
        let prog = ast::parse(&toks)?;
        let name = path.file_stem().unwrap().to_string_lossy().to_string();

        // O0
        let m0 = ir::lower(&prog)?;
        let f0 = &m0.functions[0];
        let (mi0, _) = codegen::codegen_function(f0)?;
        let cycles_o0 = sim::simulate(&list_schedule(mi0)).cycles;

        // O2
        let mut m2 = ir::lower(&prog)?;
        aiec::passes::run_default_pipeline(&mut m2)?;
        let f2 = &m2.functions[0];
        let (mi2, _) = codegen::codegen_function(f2)?;
        let cycles_o2 = sim::simulate(&list_schedule(mi2)).cycles;

        let speedup = cycles_o0 as f32 / cycles_o2.max(1) as f32;
        println!("{:<30} {:>10} {:>10} {:>7.2}x", name, cycles_o0, cycles_o2, speedup);
    }
    Ok(())
}
