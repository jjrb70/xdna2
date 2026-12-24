# npu_demo — Live-Peak-Benchmark auf AMD Strix NPU

Dieser Ordner enthält den vollständigen reproduzierbaren Stack, der **44,83 TOPS INT8
live** auf der XDNA2-NPU erreicht.

## Kernel-Varianten (`*.cc`)

| Datei | Beschreibung | Peak |
|---|---|---|
| `int8_kernel_tpl.cc` | INT8 vmac single-chain (Baseline) | ~1,7 TOPS |
| `kernel_dual.cc` | Dual-MAC VLIW chain | 2,2 TOPS |
| `kernel_quad.cc` | Quad-Akkumulator (zeigt 2-MAC-Unit-Limit) | 1,8 TOPS |
| `kernel_wide.cc` | 128-lane int8 statt 64 | 1,8 TOPS |
| `kernel_bf16.cc` | BF16 MAC | 0,88 TOPS |
| `kernel_mmul.cc` | `mmul<8,8,8>` single (ML-Subarray-Pfad) | 13,2 TOPS |
| `kernel_mmul2.cc` | **`mmul<8,8,8>` dual-chain (FINAL PEAK)** | **44,8 TOPS** |
| `kernel_i8i4.cc` | int8 × int4 `mmul<4,16,16>` | 8,8 TOPS |
| `gemv_kernel.cc` | GEMV für LLM-Decode | ~17 GOPS |

## MLIR-Designs (`mc_C*_T*.mlir`)

Multi-Column IRON-Designs, parametrisch skalierbar:

| Datei | Tiles | Note |
|---|---|---|
| `mc_C1_T4.mlir` | 4 | 1 Column × 4 Rows |
| `mc_C2_T4.mlir` | 8 | |
| `mc_C4_T4.mlir` | 16 | |
| `mc_C8_T4.mlir` | 32 | **Peak-Topologie** |

Gleiche Topologie wird via `multi_col_design.py` neu generiert:

```bash
NUM_COLS=8 NUM_TILES=4 python multi_col_design.py > mc_C8_T4.mlir
```

## Runner (`bench_*.cpp`)

| Binary | Zweck |
|---|---|
| `bench_mmul` | mmul-basierte Benchmarks, Timing + TOPS-Rechnung |
| `bench_col` | Multi-Column vmac-Benchmarks |
| `bench_multi` | 1-Column Multi-Tile Benchmarks |
| `bench_gemv` | LLM-Decode-GEMV Benchmark mit Qwen-7B-Projektion |

## Peak-Lauf

Das Peak-Ergebnis (44,83 TOPS) reproduziert sich in 3 Schritten:

```bash
export PEANO=$VENV/lib/python3.13/site-packages/llvm-aie/bin/clang++
export AIEAPI=$VENV/lib/python3.13/site-packages/mlir_aie/include
export PEANO_INSTALL_DIR=$VENV/lib/python3.13/site-packages/llvm-aie
export PATH=$VENV/lib/python3.13/site-packages/mlir_aie/bin:$PATH

# 1. Kernel compilen
$PEANO --target=aie2p-none-unknown-elf -std=c++20 \
  -I$AIEAPI -D__AIE_API_AIE_ADF_HPP__ -DNOCPP -DDEPTH=131072 -O3 \
  -c kernel_mmul2.cc -o int8_kernel.o

# 2. xclbin (32 Tiles) bauen
aiecc --peano $PEANO_INSTALL_DIR \
  --xclbin-name=peak.xclbin --get-xclbin --get-npu-insts mc_C8_T4.mlir

# 3. Live messen
./bench_mmul peak.xclbin insts_main_seq.bin 500 131072 8 4
```

Erwartete Ausgabe:

```
mmul C=8 T=4 total=32 us=~390 GOPS=~44800 TOPS=~44.8
```

## Alle Messwerte

Siehe [`../BENCHMARKS.md`](../BENCHMARKS.md) für die vollständige Tabelle aller 23
Live-Messungen über 9 Autotune-Stufen.
