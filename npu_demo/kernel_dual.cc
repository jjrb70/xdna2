// Variante A: Dual-MAC-Chain für VLIW-Dual-Issue
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b, int8_t *restrict c) {
    constexpr int LEN = 64, N = 256;
    for (int i = 0; i < N; i += LEN) {
        auto va = load_v<LEN>(a + i);
        auto vb = load_v<LEN>(b + i);
        accum<acc32, LEN> acc1 = zeros<acc32, LEN>();
        accum<acc32, LEN> acc2 = zeros<acc32, LEN>();
        for (int k = 0; k < DEPTH/2; ++k) {
            chess_prepare_for_pipelining
            acc1 = mac(acc1, va, vb);
            acc2 = mac(acc2, va, vb);
        }
        auto v1 = acc1.to_vector<int8>(0);
        auto v2 = acc2.to_vector<int8>(0);
        auto vc = add(v1, v2);
        store_v(c + i, vc);
    }
}
