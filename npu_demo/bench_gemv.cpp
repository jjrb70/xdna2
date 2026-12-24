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
    int C = 8, T = 4, ROWS = 32, COLS = 1024;
    int W_SIZE = ROWS * COLS;
    int X_SIZE = COLS;
    int Y_SIZE = ROWS;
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
    auto bo_w = xrt::bo(device, W_SIZE*C, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(3));
    auto bo_x = xrt::bo(device, X_SIZE*C, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(4));
    auto bo_y = xrt::bo(device, Y_SIZE*C, XRT_BO_FLAGS_HOST_ONLY, kernel.group_id(5));
    std::memcpy(bo_instr.map<void*>(), instr_v.data(), instr_v.size()*4);
    bo_instr.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_w.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    bo_x.sync(XCL_BO_SYNC_BO_TO_DEVICE);
    for (int w = 0; w < 3; ++w) { auto r = kernel(3, bo_instr, instr_v.size(), bo_w, bo_x, bo_y); r.wait(); }
    auto start = std::chrono::steady_clock::now();
    for (int i = 0; i < iters; ++i) { auto r = kernel(3, bo_instr, instr_v.size(), bo_w, bo_x, bo_y); r.wait(); }
    double s = std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
    double us = s/iters*1e6;
    int K = C * T;
    // Pro Call: ROWS × COLS × K Tiles × 2 (mul+add)
    double ops = double(ROWS) * COLS * K * 2.0;
    double gops = ops*iters/s/1e9;
    // Qwen-7B hat ~140 decoder layer-passes, mit MatMul 3584x3584 pro Layer
    // Unser bench macht ROWS=32 × COLS=1024 pro Tile = 32KB Gewichte durchrechnen
    // Echte Qwen-Dim: skaliert hoch ~ (3584*3584)/(32*1024*32) = 12.25 Gewichte-GEMMs pro call
    // Pro Token: ~4 solche GEMMs × 28 layers = 112 äquiv calls
    // Token-Rate = iters / 112 / Zeit
    double tokens_per_sec = iters / s / 112.0;
    std::cout << "GEMV C=" << C << " T=" << T << " ROWS=" << ROWS << " COLS=" << COLS
              << " us=" << us << " GOPS=" << gops << " TOPS=" << gops/1000
              << " est_Qwen7B_tok/s=" << tokens_per_sec << "\n";
    return 0;
}
