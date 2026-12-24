// BFP16 shared-exponent mmul — AMDs Haupt-ML-Datentyp auf aie2p
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b, int8_t *restrict c) {
    using MMUL = aie::mmul<8, 8, 16, bfp16ebs8, bfp16ebs8, 32>;
    auto va = load_v<8*8>(reinterpret_cast<bfp16ebs8*>(a));
    auto vb = load_v<8*16>(reinterpret_cast<bfp16ebs8*>(b));
    MMUL m;
    m.mul(va, vb);
    for (int k = 0; k < DEPTH - 1; ++k) {
        chess_prepare_for_pipelining
        m.mac(va, vb);
    }
    auto vc = m.to_vector<bfloat16>(0);
    store_v(reinterpret_cast<bfloat16*>(c), vc);
}
