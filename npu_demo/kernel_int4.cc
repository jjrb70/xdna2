// INT4 mmul — physikalisch >50 TOPS Potenzial
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif

// mmul<1,128,64, int4,int4, 32>: 16384 ops/mmul (8× mehr als int8 mmul<8,8,8>)
// A: 1 row × 128 int4 = 64 bytes
// B: 128 × 64 int4 = 4096 bytes (grosse Matrix)
// C: 1 × 64 int32 = 256 bytes
// Kernel-Signatur: a (64B), b (4096B), c (256B)
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b, int8_t *restrict c) {
    using MMUL = aie::mmul<1, 128, 64, int4_t, int4_t, acc32>;
    auto va = load_v<128>(reinterpret_cast<int4_t*>(a));
    auto vb = load_v<128*64>(reinterpret_cast<int4_t*>(b));
    MMUL m;
    m.mul(va, vb);
    for (int k = 0; k < DEPTH - 1; ++k) {
        chess_prepare_for_pipelining
        m.mac(va, vb);
    }
    // Zum Speichern: accumulator → int8 (64 elements × int8 = 64 bytes)
    auto vc = m.to_vector<int8>(0);
    store_v(c, vc);
}
