// GEMV für LLM-Decode (pro Token): y[r] = sum_c W[r,c] * x[c]
// Pro Tile: COLS × ROWS_PER_TILE ops, 32 Tiles decken volle Matrix ab
#include <aie_api/aie.hpp>
using namespace aie;

#ifndef ROWS_PER_TILE
#define ROWS_PER_TILE 32
#endif
#ifndef COLS
#define COLS 1024
#endif

extern "C" void bench_mac(int8_t *restrict w, int8_t *restrict x, int8_t *restrict y) {
    constexpr int LANES = 32;  // 32 rows × 32 lanes passt in 1 pass
    accum<acc32, LANES> acc1 = zeros<acc32, LANES>();
    accum<acc32, LANES> acc2 = zeros<acc32, LANES>();
    for (int c = 0; c < COLS; c += 2) {
        chess_prepare_for_pipelining
        auto wv1 = load_v<LANES>(w + c * LANES);
        auto wv2 = load_v<LANES>(w + (c+1) * LANES);
        int8_t xs1 = x[c];
        int8_t xs2 = x[c+1];
        acc1 = mac(acc1, wv1, broadcast<int8, LANES>(xs1));
        acc2 = mac(acc2, wv2, broadcast<int8, LANES>(xs2));
    }
    auto v1 = acc1.to_vector<int8>(0);
    auto v2 = acc2.to_vector<int8>(0);
    auto out = add(v1, v2);
    store_v(y, out);
}
