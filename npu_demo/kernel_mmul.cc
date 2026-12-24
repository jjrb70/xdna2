// Variante E: mmul<8,8,8> — ML-MatMul-Primitiv der aie2p (50-TOPS-Pfad!)
#include <aie_api/aie.hpp>
#include <aie_api/aie_adf.hpp>
using namespace aie;

#ifndef DEPTH
#define DEPTH 1024
#endif

// 8×8 × 8×8 → 8×8 MatMul, int8 × int8 → acc32
// Pro mmul.mac(): 8*8*8*2 = 1024 ops
// Pro Call: 1 lane-group * DEPTH macs = DEPTH * 1024 ops
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b,
                          int8_t *restrict c) {
    using MMUL = aie::mmul<8, 8, 8, int8, int8, acc32>;
    // 8×8 Matrix = 64 bytes. Input a hat N=256 = 4 matrix-slots
    constexpr int MAT = 64;
    constexpr int N = 256;
    for (int i = 0; i < N; i += MAT) {
        auto va = load_v<MAT>(a + i);  // 8x8 Matrix A
        auto vb = load_v<MAT>(b + i);  // 8x8 Matrix B
        MMUL m;
        m.mul(va, vb);
        for (int k = 0; k < DEPTH - 1; ++k) {
            chess_prepare_for_pipelining
            m.mac(va, vb);
        }
        auto vc = m.to_vector<int8>(0);
        store_v(c + i, vc);
    }
}
