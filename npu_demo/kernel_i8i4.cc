// INT8 × INT4 mmul: physikalisch 2× int8×int8-Peak → 100 TOPS Potenzial
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif

// mmul<4, 16, 16, int8, int4, 32>: 4*16*16*2 = 2048 ops pro mmul (2× int8×int8!)
// A: 4 × 16 int8 = 64 bytes
// B: 16 × 16 int4 = 128 bytes (nibble-packed)
// C: 4 × 16 acc32 = 256 bytes
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b, int8_t *restrict c) {
    using MMUL = aie::mmul<4, 16, 16, int8, int4_t, acc32>;
    auto va = load_v<4*16>(a);
    auto vb = load_v<16*16>(reinterpret_cast<int4_t*>(b));
    MMUL m;
    m.mul(va, vb);
    for (int k = 0; k < DEPTH - 1; ++k) {
        chess_prepare_for_pipelining
        m.mac(va, vb);
    }
    auto vc = m.to_vector<int8>(0);
    store_v(c, vc);
}
