// Compute-heavy kernel: pro 256-Elements-Eingabe 1024 vmacs = SEHR rechen-lastig.
// 32 lanes * 1024 macs * 2 ops (1 mul + 1 add pro mac) = 65536 ops/256-tile
// Pro Call also (256/32)*1024*32*2 = 524288 ops = 0.5M ops/call.
#include <aie_api/aie.hpp>
using namespace aie;

extern "C" void bench_mac(int16_t *restrict a, int16_t *restrict b,
                          int16_t *restrict c) {
    constexpr int LEN = 32;
    constexpr int N = 256;
    constexpr int DEPTH = 16384;
    for (int i = 0; i < N; i += LEN) {
        auto va = load_v<LEN>(a + i);
        auto vb = load_v<LEN>(b + i);
        accum<acc32, LEN> acc = zeros<acc32, LEN>();
        for (int k = 0; k < DEPTH; ++k) {
            chess_prepare_for_pipelining
            acc = mac(acc, va, vb);
        }
        auto vc = acc.to_vector<int16>(0);
        store_v(c + i, vc);
    }
}
