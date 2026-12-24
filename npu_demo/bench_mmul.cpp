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
    double depth = std::stod(argv[4]);
    int C = std::stoi(argv[5]), T = std::stoi(argv[6]);
    const int N = 256; int total = N * C;
    std::ifstream f(argv[2], std::ios::binary | std::ios::ate);
    auto size = f.tellg(); f.seekg(0);
    std::vector<uint32_t> instr_v(size/4);
    f.read(reinterpret_cast<char*>(instr_v.data()), size);
    auto device = xrt::device(0);
    std::string path = argv[1];
    auto xclbin = xrt::xclbin(path);
    std::string kname;
    for (auto& k : xclbin.get_kernels()) if (k.get_name().rfind("MLIR_AIE", 0) == 0) { kname = k.get_name(); break; }
    device.register_xclbin(xclbin);
    xrt::hw_context ctx(device, xclbin.get_uuid());
    auto kernel = xrt::kernel(ctx, kname);
    auto bo_instr = xrt::bo(device, instr_v.size()*4, XCL_BO_FLAGS_CACHEABLE, kernel.group_id(1));
    auto bo_a = xrt::bo(device, total, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(3));
    auto bo_b = xrt::bo(device, total, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(4));
    auto bo_c = xrt::bo(device, total, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(5));
    std::memcpy(bo_instr.map<void*>(), instr_v.data(), instr_v.size()*4);
    bo_instr.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_a.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_b.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    for (int w = 0; w < 3; ++w) { auto r = kernel(3, bo_instr, instr_v.size(), bo_a, bo_b, bo_c); r.wait(); }
    auto start = std::chrono::steady_clock::now();
    for (int i = 0; i < iters; ++i) { auto r = kernel(3, bo_instr, instr_v.size(), bo_a, bo_b, bo_c); r.wait(); }
    double s = std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
    double us = s/iters*1e6;
    int K = C * T;
    // mmul<8,8,8>: pro call 4 matrix-slots * 1024 ops/mmul * DEPTH * K tiles
    double ops = 4.0 * 1024.0 * depth * K;
    double gops = ops*iters/s/1e9;
    std::cout << "mmul C=" << C << " T=" << T << " total=" << K << " us=" << us
              << " GOPS=" << gops << " TOPS=" << gops/1000 << "\n";
    return 0;
}
