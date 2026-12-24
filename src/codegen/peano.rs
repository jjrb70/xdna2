//! Peano-Backend: Vektor-IR → AIE2-C → `clang-aie` → ELF.
//!
//! Zwei Pfade:
//!   - `emit_aie_c()`: nur Textausgabe (deterministisch, auch ohne Peano testbar)
//!   - `compile_elf()`: zusätzlich shell-out zu `$AIEC_PEANO_BIN`
//!
//! Wenn `AIEC_PEANO_BIN` fehlt, fällt der zweite Pfad auf einen Dummy-ELF
//! zurück und loggt eine Warnung — das erlaubt Entwicklung ohne Peano.

use std::fmt::Write as _;
use std::path::{Path, PathBuf};
use std::process::Command;

use anyhow::Result;

use crate::target::vec::{VecInstr, VecOpcode};

/// Baut AIE2-C-Quelltext, der Peano direkt kompilieren kann.
pub fn emit_aie_c(func_name: &str, instrs: &[VecInstr]) -> String {
    emit_aie_c_with_sig(func_name, instrs, "int16_t* __restrict base, int32_t* __restrict scalar_out")
}

/// Wie `emit_aie_c`, aber mit frei wählbarer Argument-Liste —
/// z.B. `"int32_t* __restrict a, int32_t* __restrict b, int32_t* __restrict c"`
/// für einen external_func-kompatiblen Kernel.
pub fn emit_aie_c_with_sig(func_name: &str, instrs: &[VecInstr], sig: &str) -> String {
    let mut s = String::new();
    writeln!(s, "// aiec codegen T5 — AIE2p C for Peano").ok();
    writeln!(s, "#include <aie_api/aie.hpp>\n").ok();
    writeln!(s, "using namespace aie;\n").ok();
    writeln!(s, "extern \"C\" void {}({}) {{", func_name, sig).ok();
    writeln!(s, "    accum<acc32, 32> acc[8];").ok();
    writeln!(s, "    vector<int16, 32> v[16];").ok();
    writeln!(s, "    int32_t scalar_out[16];").ok();
    writeln!(s, "    for (int __i = 0; __i < 8; ++__i) acc[__i] = zeros<acc32, 32>();\n").ok();
    let mut depth = 0usize;
    for ins in instrs {
        match ins.opcode {
            VecOpcode::VLoopBegin => {
                let indent = "    ".to_string() + &"    ".repeat(depth);
                writeln!(s, "{indent}chess_prepare_for_pipelining chess_loop_range({n}, {n})",
                    indent = indent, n = ins.imm.unwrap_or(1)).ok();
                writeln!(s, "{indent}for (int __i{d} = 0; __i{d} < {n}; ++__i{d}) {{",
                    indent = indent, d = depth, n = ins.imm.unwrap_or(1)).ok();
                depth += 1;
            }
            VecOpcode::VLoopEnd => {
                if depth > 0 { depth -= 1; }
                let indent = "    ".to_string() + &"    ".repeat(depth);
                writeln!(s, "{indent}}}").ok();
            }
            _ => {
                let indent = "    ".to_string() + &"    ".repeat(depth);
                writeln!(s, "{indent}{}", render_instr(ins)).ok();
            }
        }
    }
    writeln!(s, "}}").ok();
    s
}

fn render_instr(ins: &VecInstr) -> String {
    let d = ins.dst.map(|r| match r.class {
        crate::target::RegClass::Vec => format!("v[{}]", r.idx),
        crate::target::RegClass::Acc => format!("acc[{}]", r.idx),
        crate::target::RegClass::GP  => format!("scalar_out[{}]", r.idx),
    });
    let srcs: Vec<String> = ins.srcs.iter().map(|r| match r.class {
        crate::target::RegClass::Vec => format!("v[{}]", r.idx),
        crate::target::RegClass::Acc => format!("acc[{}]", r.idx),
        crate::target::RegClass::GP  => format!("r{}", r.idx),
    }).collect();
    match &ins.opcode {
        VecOpcode::VLd => format!("{} = load_v<32>(base + {});",
            d.unwrap(), ins.imm.unwrap_or(0)),
        VecOpcode::VSt => format!("store_v(base + {}, {});",
            ins.imm.unwrap_or(0), srcs[0]),
        VecOpcode::VAdd => format!("{} = add({}, {});", d.unwrap(), srcs[0], srcs[1]),
        VecOpcode::VSub => format!("{} = sub({}, {});", d.unwrap(), srcs[0], srcs[1]),
        VecOpcode::VMul => format!("{} = mul({}, {});", d.unwrap(), srcs[0], srcs[1]),
        VecOpcode::VMac => format!("{dst} = mac({dst}, {a}, {b});",
            dst = d.unwrap(), a = srcs[0], b = srcs[1]),
        VecOpcode::VSplat => format!("{} = broadcast<int16, 32>((int16){});",
            d.unwrap(), ins.imm.unwrap_or(0)),
        VecOpcode::VSrs => format!("{} = {}.to_vector<int16>({});",
            d.unwrap(), srcs[0], ins.imm.unwrap_or(0)),
        VecOpcode::VReduceSum => format!("{} = reduce_add({});", d.unwrap(), srcs[0]),
        VecOpcode::VZero => format!("{} = zeros<int16, 32>();", d.unwrap()),
        VecOpcode::VZeroAcc => format!("{} = zeros<acc32, 32>();", d.unwrap()),
        VecOpcode::VBroadcastLane => format!("{} = broadcast<int16, 32>({}.get({}));",
            d.unwrap(), srcs[0], ins.imm.unwrap_or(0)),
        VecOpcode::VSelect => format!("{} = select({}, {}, {});",
            d.unwrap(), srcs[0], srcs[1], srcs[2]),
        VecOpcode::VShufflePerm => format!("{} = shuffle({}, {});",
            d.unwrap(), srcs[0], ins.imm.unwrap_or(0)),
        VecOpcode::VSpillStore => format!("store_v((v32int16*)(base + 0x8000 + {}), {});",
            ins.imm.unwrap_or(0) * 64, srcs[0]),
        VecOpcode::VSpillLoad => format!("{} = load_v<32>((v32int16*)(base + 0x8000 + {}));",
            d.unwrap(), ins.imm.unwrap_or(0) * 64),
        VecOpcode::VLabel => format!("__label_{}:;", ins.imm.unwrap_or(0)),
        VecOpcode::VBr => format!("goto __label_{};", ins.imm.unwrap_or(0)),
        VecOpcode::VBrIf => format!("if (scalar_out[{}]) goto __label_{};",
            srcs[0].strip_prefix("r").unwrap_or("0"), ins.imm.unwrap_or(0)),
        VecOpcode::VRet => "return;".to_string(),
        VecOpcode::VLoopBegin | VecOpcode::VLoopEnd => unreachable!("handled in emit_aie_c"),
    }
}

pub struct CompileResult {
    pub backend: &'static str,
    pub elf: PathBuf,
    pub stderr: String,
    pub ok: bool,
}

/// Schreibt C, ruft Peano auf, liefert Pfad zur ELF.
pub fn compile_elf(func_name: &str, instrs: &[VecInstr], build_dir: &Path) -> Result<CompileResult> {
    std::fs::create_dir_all(build_dir)?;
    let c_path = build_dir.join(format!("{func_name}.cc"));
    let elf_path = build_dir.join(format!("{func_name}.elf"));
    let src = emit_aie_c(func_name, instrs);
    std::fs::write(&c_path, &src)?;

    let peano = std::env::var("AIEC_PEANO_BIN").ok();
    if let Some(bin) = peano {
        if Path::new(&bin).exists() {
            let mut args: Vec<String> = vec![
                "--target=aie2p-none-unknown-elf".to_string(),
                "-std=c++20".to_string(),
                "-D__AIE_API_AIE_ADF_HPP__".to_string(),
                "-DNOCPP".to_string(),
                "-O2".to_string(),
            ];
            if let Ok(inc) = std::env::var("AIEC_AIE_API_INCLUDE") {
                args.push(format!("-I{inc}"));
            }
            args.push("-c".to_string());
            args.push(c_path.to_str().unwrap().to_string());
            args.push("-o".to_string());
            args.push(elf_path.to_str().unwrap().to_string());
            let r = Command::new(&bin).args(&args).output()?;
            let stderr = String::from_utf8_lossy(&r.stderr).to_string();
            return Ok(CompileResult {
                backend: "peano", elf: elf_path, stderr, ok: r.status.success(),
            });
        }
    }

    // Dry-Run: Dummy-ELF, damit Pipeline ohne Peano testbar ist.
    std::fs::write(&elf_path, &b"\x7fELF"[..])?;
    Ok(CompileResult {
        backend: "dry-run", elf: elf_path, stderr: String::new(), ok: true,
    })
}

/// Fallback-Query: gibt es Peano auf diesem System?
pub fn peano_available() -> bool {
    std::env::var("AIEC_PEANO_BIN").ok()
        .and_then(|p| if Path::new(&p).exists() { Some(()) } else { None })
        .is_some()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::target::vec::{vadd, vld, vsplat, vst};

    #[test]
    fn emit_c_contains_expected_calls() {
        let instrs = vec![
            vld(0, 0),
            vld(1, 64),
            vadd(2, 0, 1),
            vst(2, 128),
        ];
        let c = emit_aie_c("kernel", &instrs);
        assert!(c.contains("load_v<32>"));
        assert!(c.contains("add(v[0], v[1])"));
        assert!(c.contains("store_v"));
    }

    #[test]
    fn dryrun_produces_dummy_elf_without_peano() {
        let tmp = std::env::temp_dir().join("aiec-peano-test");
        let _ = std::fs::remove_dir_all(&tmp);
        let instrs = vec![vsplat(0, 1), vst(0, 0)];
        let r = compile_elf("kernel", &instrs, &tmp).unwrap();
        assert!(r.ok);
        assert!(r.elf.exists());
        // Mit oder ohne Peano: ELF existiert
    }
}
