#include <chrono>
#include <cstring>
#include <fstream>
#include <iostream>
#include <vector>
#include "xrt/xrt_bo.h"
#include "xrt/xrt_device.h"
#include "xrt/xrt_kernel.h"

int main(int argc, char** argv) {
    int iters = std::stoi(argv[3]);
    std::ifstream f(argv[2], std::ios::binary | std::ios::ate);
    auto size = f.tellg(); f.seekg(0);
    std::vector<uint32_t> instr_v(size / sizeof(uint32_t));
    f.read(reinterpret_cast<char*>(instr_v.data()), size);
    std::cerr << "instr size " << instr_v.size() << "\n";

    auto device = xrt::device(0); std::cerr << "dev ok\n";
    std::string path = argv[1];
    auto xclbin = xrt::xclbin(path); std::cerr << "xclbin ok\n";
    std::string kname;
    for (auto& k : xclbin.get_kernels()) {
        if (k.get_name().rfind("MLIR_AIE", 0) == 0) { kname = k.get_name(); break; }
    }
    std::cerr << "kernel: " << kname << "\n";
    device.register_xclbin(xclbin); std::cerr << "register ok\n";
    xrt::hw_context ctx(device, xclbin.get_uuid()); std::cerr << "ctx ok\n";
    auto kernel = xrt::kernel(ctx, kname); std::cerr << "kernel ok\n";

    const int N = 256;
    auto bo_instr = xrt::bo(device, instr_v.size() * sizeof(uint32_t),
        XCL_BO_FLAGS_CACHEABLE, kernel.group_id(1));
    auto bo_a = xrt::bo(device, N * sizeof(int16_t), XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(3));
    auto bo_b = xrt::bo(device, N * sizeof(int16_t), XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(4));
    auto bo_c = xrt::bo(device, N * sizeof(int16_t), XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(5));
    std::cerr << "buffers ok\n";
    void* ip = bo_instr.map<void*>();
    std::memcpy(ip, instr_v.data(), instr_v.size() * sizeof(uint32_t));
    bo_instr.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_a.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_b.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    std::cerr << "sync ok, launching...\n";

    for (int w = 0; w < 5; ++w) {
        auto r = kernel(3, bo_instr, instr_v.size(), bo_a, bo_b, bo_c);
        r.wait();
    }
    std::cerr << "warmup done\n";

    auto start = std::chrono::steady_clock::now();
    for (int i = 0; i < iters; ++i) {
        auto r = kernel(3, bo_instr, instr_v.size(), bo_a, bo_b, bo_c);
        r.wait();
    }
    auto elapsed = std::chrono::steady_clock::now() - start;
    double s = std::chrono::duration<double>(elapsed).count();
    double us = s / iters * 1e6;
    double ops_per_call = 256.0 * 16384.0 * 2.0;
    double gops = ops_per_call * iters / s / 1e9;
    std::cout << "iters=" << iters << " elapsed=" << s << "s us/call=" << us
              << " GOPS=" << gops << " TOPS=" << gops/1000 << "\n";
    return 0;
}
