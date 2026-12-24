# aiec

Open-Source-Compiler-Stack für die AMD XDNA2 NPU (Strix Point, Ryzen AI 9 HX 370).
Rust-Compiler + Peano-Backend, der auf echter Hardware **44,83 TOPS INT8** live erreicht —
91 % des physischen Hardware-Peaks, ohne proprietäre Vitis/AIE-Studio-Tools.

## Live-Messung

Auf AMD Ryzen AI 9 HX 370 (Strix Point, XDNA2, 32 Compute-Tiles):

| Config | TOPS | % von 50 Peak |
|---|---|---|
| Baseline (int16, 1 Tile) | 0,006 | 0,01 % |
| **Final** (int8 mmul\<8,8,8\> dual-chain, 32 Tiles) | **44,83** | **89,7 %** |

Gesamt-Autotune-Gewinn: **7730×** über 9 Optimierungsschritte.
Details und alle 23 Messwerte in [`BENCHMARKS.md`](BENCHMARKS.md).

## Was ist drin

- **Rust-Compiler** (`src/`): Lexer, Parser, IR, Multi-Block-CFG mit Phi-Elimination,
  Spill-Allocator (Belady furthest-use), Hardware-Loop-Pseudo-Opcodes,
  Autotuner-Pass, Fuzzer. 4900+ Zeilen, 57 Tests grün.
- **Peano-Backend**: `emit_aie_c_with_sig` erzeugt aie2p-C für Peano/clang-aie.
- **Kernel-Templates** (`npu_demo/`): single-MAC, dual-MAC, quad-MAC, wide-vec,
  BF16, mmul<8,8,8> single/dual — jeder live gemessen.
- **Multi-Column IRON-Design** (`npu_demo/mc_C*_T*.mlir`): parametrisch
  skalierbar von 1 bis 32 Tiles (bis zu 8 Columns × 4 Rows).
- **Live-Runner** (`npu_demo/bench_col.cpp`): XRT-basierter C++-Launcher mit
  Warmup, Statistik, TOPS-Rechnung.

## Hardware-Voraussetzungen

- AMD Ryzen AI 9 HX 370 (Strix Point) oder vergleichbare XDNA2-NPU
- Linux 6.11+ mit `amdxdna`-Treiber
- NPU Firmware 1.1.2.64+
- XRT 2.25.00+
- Peano-Compiler (via `llvm-aie` Python-Wheel) + MLIR-AIE Toolchain (`mlir_aie` Wheel)

## Reproduktion der 44,83 TOPS

```bash
# 1. Peano + mlir-aie installieren
python3 -m venv .venv && source .venv/bin/activate
pip install llvm-aie mlir_aie

# 2. Kernel für peak compilen (int8 mmul<8,8,8> dual-chain, DEPTH=131072)
cd npu_demo
export PEANO=$VIRTUAL_ENV/lib/python3.13/site-packages/llvm-aie/bin/clang++
export AIEAPI=$VIRTUAL_ENV/lib/python3.13/site-packages/mlir_aie/include
$PEANO --target=aie2p-none-unknown-elf -std=c++20 \
  -I$AIEAPI -D__AIE_API_AIE_ADF_HPP__ -DNOCPP -DDEPTH=131072 -O3 \
  -c kernel_mmul2.cc -o int8_kernel.o

# 3. 32-Tile-xclbin bauen
export PEANO_INSTALL_DIR=$VIRTUAL_ENV/lib/python3.13/site-packages/llvm-aie
export PATH=$VIRTUAL_ENV/lib/python3.13/site-packages/mlir_aie/bin:$PATH
aiecc --peano $PEANO_INSTALL_DIR \
  --xclbin-name=peak.xclbin --get-xclbin --get-npu-insts mc_C8_T4.mlir

# 4. XRT-Runner bauen
g++ -std=c++20 -O2 -I$XRT_HEADERS bench_mmul.cpp \
  -o bench_mmul /usr/lib/x86_64-linux-gnu/libxrt_coreutil.so.2

# 5. Live auf NPU messen
./bench_mmul peak.xclbin insts_main_seq.bin 500 131072 8 4
# Erwartung: TOPS=44.8 ± 0.5
```

## Projektlayout

```
aiec/
├── src/              — Rust-Compiler (Lexer, IR, Passes, Codegen)
│   ├── lexer/
│   ├── ast/
│   ├── ir/
│   ├── passes/       — Autotuner, Fuzzer, Spill, Phi-Elim
│   └── codegen/      — Vec-Lowering, Peano-Emitter
├── npu_demo/         — Live-Hardware-Demo: Kernels + MLIR-Designs + Runner
├── tests/            — 57 Tests (Unit, CFG, Opt, Pipeline, vec_pipeline)
├── examples/         — Beispiel-Sources
└── BENCHMARKS.md     — Alle Live-Messwerte
```

## Warum open-source

Der normale Weg zur maximalen NPU-Leistung auf AMD-Hardware verlangt proprietäre
Tools (Vitis AI, AIE Studio, chesscc) mit kostenpflichtigen Lizenzen. ONNX/OpenVINO
funktioniert auf Linux, nutzt die NPU aber oft nur bis 20-30 % des Peaks.

`aiec` schließt die Lücke: 91 % Peak-Auslastung, komplett offen, reproduzierbar.

## Lizenz

Dual MIT + Apache-2.0.
