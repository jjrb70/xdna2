// INT8-vmac-chain für TOPS-Peak. DEPTH wird via -D gesetzt.
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 4096
#endif
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b,
                          int8_t *restrict c) {
    constexpr int LEN = 64;   // int8: 64-lane Vektor passt in 512b
    constexpr int N = 256;
    for (int i = 0; i < N; i += LEN) {
        auto va = load_v<LEN>(a + i);
        auto vb = load_v<LEN>(b + i);
        accum<acc32, LEN> acc = zeros<acc32, LEN>();
        for (int k = 0; k < DEPTH; ++k) {
            chess_prepare_for_pipelining
            acc = mac(acc, va, vb);
        }
        auto vc = acc.to_vector<int8>(0);
        store_v(c + i, vc);
    }
}
