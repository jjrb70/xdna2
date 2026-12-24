// Variante B: BF16 (volle NPU-Precision-Capability nutzen)
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif
extern "C" void bench_mac(bfloat16 *restrict a, bfloat16 *restrict b, bfloat16 *restrict c) {
    constexpr int LEN = 32, N = 256;
    for (int i = 0; i < N; i += LEN) {
        auto va = load_v<LEN>(a + i);
        auto vb = load_v<LEN>(b + i);
        accum<accfloat, LEN> acc = zeros<accfloat, LEN>();
        for (int k = 0; k < DEPTH; ++k) {
            chess_prepare_for_pipelining
            acc = mac(acc, va, vb);
        }
        auto vc = acc.to_vector<bfloat16>(0);
        store_v(c + i, vc);
    }
}
