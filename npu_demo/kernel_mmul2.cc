#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b, int8_t *restrict c) {
    using MMUL = aie::mmul<8, 8, 8, int8, int8, acc32>;
    constexpr int MAT = 64, N = 256;
    for (int i = 0; i < N; i += MAT) {
        auto va = load_v<MAT>(a + i);
        auto vb = load_v<MAT>(b + i);
        MMUL m1, m2;
        m1.mul(va, vb);
        m2.mul(va, vb);
        for (int k = 0; k < (DEPTH-1)/2; ++k) {
            chess_prepare_for_pipelining
            m1.mac(va, vb);
            m2.mac(va, vb);
        }
        auto v1 = m1.to_vector<int8>(0);
        auto v2 = m2.to_vector<int8>(0);
        auto vc = add(v1, v2);
        store_v(c + i, vc);
    }
}
