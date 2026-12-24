// Pure-timing runner: kein Verify, nur wall-clock, für TOPS-Messung.
#include <chrono>
#include <cstring>
#include <fstream>
#include <iostream>
#include <vector>

#include "xrt/xrt_bo.h"
#include "xrt/xrt_device.h"
#include "xrt/xrt_kernel.h"

constexpr int N = 256;
constexpr int SIZE_BYTES = N * sizeof(int16_t);

std::vector<uint32_t> load_bin(const std::string& p) {
    std::ifstream f(p, std::ios::binary | std::ios::ate);
    auto size = f.tellg(); f.seekg(0);
    std::vector<uint32_t> v(size / sizeof(uint32_t));
    f.read(reinterpret_cast<char*>(v.data()), size);
    return v;
}

int main(int argc, char** argv) {
    if (argc < 4) { std::cerr << "usage: " << argv[0] << " xclbin insts.bin iters\n"; return 1; }
    auto instr_v = load_bin(argv[2]);
    int iters = std::stoi(argv[3]);

    auto device = xrt::device(0);
    std::string xclbin_path = argv[1];
    auto xclbin = xrt::xclbin(xclbin_path);
    auto k = *std::find_if(xclbin.get_kernels().begin(), xclbin.get_kernels().end(),
        [](auto& k) { return k.get_name().rfind("MLIR_AIE", 0) == 0; });
    device.register_xclbin(xclbin);
    auto hwctx = xrt::hw_context(device, xclbin.get_uuid());
    auto kernel = xrt::kernel(hwctx, k.get_name());

    auto bo_instr = xrt::bo(device, instr_v.size() * sizeof(uint32_t),
        XCL_BO_FLAGS_CACHEABLE, kernel.group_id(1));
    auto bo_a = xrt::bo(device, SIZE_BYTES, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(3));
    auto bo_b = xrt::bo(device, SIZE_BYTES, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(4));
    auto bo_c = xrt::bo(device, SIZE_BYTES, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(5));

    typedef int16_t* int16p_t;
    void* instr_ptr = bo_instr.map<void*>();
    std::memcpy(instr_ptr, instr_v.data(), instr_v.size() * sizeof(uint32_t));
    int16p_t a_ptr = bo_a.map<int16p_t>();
    int16p_t b_ptr = bo_b.map<int16p_t>();
    for (int i = 0; i < N; ++i) { a_ptr[i] = 3; b_ptr[i] = 5; }

    bo_instr.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_a.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_b.sync(XCL_BO_SYNC_BO_TO_DEVICE);

    // Warmup
    for (int w = 0; w < 10; ++w) {
        auto run = kernel(3, bo_instr, instr_v.size(), bo_a, bo_b, bo_c);
        run.wait();
    }

    auto start = std::chrono::steady_clock::now();
    for (int i = 0; i < iters; ++i) {
        auto run = kernel(3, bo_instr, instr_v.size(), bo_a, bo_b, bo_c);
        run.wait();
    }
    auto elapsed = std::chrono::steady_clock::now() - start;
    double secs = std::chrono::duration<double>(elapsed).count();

    constexpr double OPS_PER_CALL = 256.0 * 1024.0 * 2.0;  // 256 el, 1024 MACs, 2 ops/mac
    double total_ops = OPS_PER_CALL * iters;
    double gops = total_ops / secs / 1e9;
    double us_per_call = secs / iters * 1e6;

    std::cout << "iters:           " << iters << "\n";
    std::cout << "elapsed (s):     " << secs << "\n";
    std::cout << "us per call:     " << us_per_call << "\n";
    std::cout << "ops per call:    " << OPS_PER_CALL << " (256 el * 1024 macs * 2)\n";
    std::cout << "total ops:       " << total_ops << "\n";
    std::cout << "GOPS:            " << gops << "\n";
    std::cout << "TOPS:            " << gops / 1000.0 << "\n";
    return 0;
}
