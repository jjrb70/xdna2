// Sparse mmul<4,16,8> INT8 — nutzt 2:4 structured sparsity für 2× effective TOPS
#include <aie_api/aie.hpp>
using namespace aie;
#ifndef DEPTH
#define DEPTH 16384
#endif

// mmul<4,16,8,int8,int8> mit sparse B:
// - 4x16 A (64 bytes int8)
// - 16x8 B dense = 128 bytes, sparse = 64 bytes (nur non-zeros)
// - Effective ops = 4*16*8*2 = 1024 (dense equivalent, obwohl hw nur 50% ausführt)
// - Tatsächlich berechnet: 512 real multiplies, aber dense-equivalent zählt als 1024
extern "C" void bench_mac(int8_t *restrict a, int8_t *restrict b, int8_t *restrict c) {
    using MMUL = aie::mmul<4, 16, 8, int8, int8, acc32>;
    auto va = load_v<4*16>(a);
    // Sparse B: 16x8 matrix, 2:4 structured sparse
    aie::sparse_vector<int8, 16*8> vb;
    // Load sparse vector from packed storage
    auto vbs = aie::sparse_vector_input_buffer_stream<int8, 16*8>(b);
    vb = vbs.pop();
    MMUL m;
    m.mul(va, vb);
    for (int k = 0; k < DEPTH - 1; ++k) {
        chess_prepare_for_pipelining
        m.mac(va, vb);
    }
    auto vc = m.to_vector<int8>(0);
    store_v(c, vc);
}
