// Von-Hand übernommener, aiec-Compiler-kompatibler Vektor-Add-Kernel.
// Repräsentiert, was `emit_aie_c_with_sig` erzeugen würde.
#include <aie_api/aie.hpp>
using namespace aie;

extern "C" void aiec_vadd(int32_t *restrict a, int32_t *restrict b,
                          int32_t *restrict c) {
    // Analog zu unseren VLd/VAdd/VSt Opcodes:
    constexpr int LEN = 16;
    constexpr int N = 256;
    for (int i = 0; i < N; i += LEN) {
        auto va = load_v<LEN>(a + i);
        auto vb = load_v<LEN>(b + i);
        auto vc = add(va, vb);
        store_v(c + i, vc);
    }
}
