// Variante D: Vierfach MAC-Chain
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
        accum<acc32, LEN> a1=zeros<acc32,LEN>(), a2=zeros<acc32,LEN>(), a3=zeros<acc32,LEN>(), a4=zeros<acc32,LEN>();
        for (int k = 0; k < DEPTH/4; ++k) {
            chess_prepare_for_pipelining
            a1 = mac(a1, va, vb);
            a2 = mac(a2, va, vb);
            a3 = mac(a3, va, vb);
            a4 = mac(a4, va, vb);
        }
        auto v1 = a1.to_vector<int8>(0);
        auto v2 = a2.to_vector<int8>(0);
        auto v3 = a3.to_vector<int8>(0);
        auto v4 = a4.to_vector<int8>(0);
        auto vc = add(add(v1, v2), add(v3, v4));
        store_v(c + i, vc);
    }
}
