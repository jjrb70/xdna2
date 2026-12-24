"builtin.module"() ({
  "aie.device"() <{device = 8 : i32, sym_name = "main"}> ({
    "func.func"() <{function_type = (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> (), sym_name = "bench_mac", sym_visibility = "private"}> ({
    }) {link_with = "int8_kernel.o"} : () -> ()
    %0 = "aie.tile"() <{col = 0 : i32, row = 0 : i32}> : () -> index
    %1 = "aie.tile"() <{col = 1 : i32, row = 0 : i32}> : () -> index
    %2 = "aie.tile"() <{col = 2 : i32, row = 0 : i32}> : () -> index
    %3 = "aie.tile"() <{col = 3 : i32, row = 0 : i32}> : () -> index
    %4 = "aie.tile"() <{col = 0 : i32, row = 2 : i32}> : () -> index
    %5 = "aie.tile"() <{col = 0 : i32, row = 3 : i32}> : () -> index
    %6 = "aie.tile"() <{col = 0 : i32, row = 4 : i32}> : () -> index
    %7 = "aie.tile"() <{col = 0 : i32, row = 5 : i32}> : () -> index
    %8 = "aie.tile"() <{col = 0 : i32, row = 6 : i32}> : () -> index
    %9 = "aie.tile"() <{col = 0 : i32, row = 7 : i32}> : () -> index
    %10 = "aie.tile"() <{col = 0 : i32, row = 8 : i32}> : () -> index
    %11 = "aie.tile"() <{col = 0 : i32, row = 9 : i32}> : () -> index
    %12 = "aie.tile"() <{col = 1 : i32, row = 2 : i32}> : () -> index
    %13 = "aie.tile"() <{col = 1 : i32, row = 3 : i32}> : () -> index
    %14 = "aie.tile"() <{col = 1 : i32, row = 4 : i32}> : () -> index
    %15 = "aie.tile"() <{col = 1 : i32, row = 5 : i32}> : () -> index
    %16 = "aie.tile"() <{col = 1 : i32, row = 6 : i32}> : () -> index
    %17 = "aie.tile"() <{col = 1 : i32, row = 7 : i32}> : () -> index
    %18 = "aie.tile"() <{col = 1 : i32, row = 8 : i32}> : () -> index
    %19 = "aie.tile"() <{col = 1 : i32, row = 9 : i32}> : () -> index
    %20 = "aie.tile"() <{col = 2 : i32, row = 2 : i32}> : () -> index
    %21 = "aie.tile"() <{col = 2 : i32, row = 3 : i32}> : () -> index
    %22 = "aie.tile"() <{col = 2 : i32, row = 4 : i32}> : () -> index
    %23 = "aie.tile"() <{col = 2 : i32, row = 5 : i32}> : () -> index
    %24 = "aie.tile"() <{col = 2 : i32, row = 6 : i32}> : () -> index
    %25 = "aie.tile"() <{col = 2 : i32, row = 7 : i32}> : () -> index
    %26 = "aie.tile"() <{col = 2 : i32, row = 8 : i32}> : () -> index
    %27 = "aie.tile"() <{col = 2 : i32, row = 9 : i32}> : () -> index
    %28 = "aie.tile"() <{col = 3 : i32, row = 2 : i32}> : () -> index
    %29 = "aie.tile"() <{col = 3 : i32, row = 3 : i32}> : () -> index
    %30 = "aie.tile"() <{col = 3 : i32, row = 4 : i32}> : () -> index
    %31 = "aie.tile"() <{col = 3 : i32, row = 5 : i32}> : () -> index
    %32 = "aie.tile"() <{col = 3 : i32, row = 6 : i32}> : () -> index
    %33 = "aie.tile"() <{col = 3 : i32, row = 7 : i32}> : () -> index
    %34 = "aie.tile"() <{col = 3 : i32, row = 8 : i32}> : () -> index
    %35 = "aie.tile"() <{col = 3 : i32, row = 9 : i32}> : () -> index
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8, %9, %10, %11) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c0"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8, %9, %10, %11) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c0"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%4, %0) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c0"}> : (index, index) -> ()
    "aie.objectfifo"(%1, %12, %13, %14, %15, %16, %17, %18, %19) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c1"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%1, %12, %13, %14, %15, %16, %17, %18, %19) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c1"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%12, %1) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c1"}> : (index, index) -> ()
    "aie.objectfifo"(%2, %20, %21, %22, %23, %24, %25, %26, %27) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c2"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%2, %20, %21, %22, %23, %24, %25, %26, %27) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c2"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%20, %2) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c2"}> : (index, index) -> ()
    "aie.objectfifo"(%3, %28, %29, %30, %31, %32, %33, %34, %35) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c3"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%3, %28, %29, %30, %31, %32, %33, %34, %35) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c3"}> : (index, index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%28, %3) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c3"}> : (index, index) -> ()
    %36 = "aie.core"(%4) ({
      %238 = "arith.constant"() <{value = 0 : index}> : () -> index
      %239 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %240 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%238, %239, %240) ({
      ^bb0(%arg34: index):
        %241 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %242 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        %243 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c0, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%241, %242, %243) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c0, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %37 = "aie.core"(%5) ({
      %233 = "arith.constant"() <{value = 0 : index}> : () -> index
      %234 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %235 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%233, %234, %235) ({
      ^bb0(%arg33: index):
        %236 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %237 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%236, %237, %236) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %38 = "aie.core"(%6) ({
      %228 = "arith.constant"() <{value = 0 : index}> : () -> index
      %229 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %230 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%228, %229, %230) ({
      ^bb0(%arg32: index):
        %231 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %232 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%231, %232, %231) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %39 = "aie.core"(%7) ({
      %223 = "arith.constant"() <{value = 0 : index}> : () -> index
      %224 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %225 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%223, %224, %225) ({
      ^bb0(%arg31: index):
        %226 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %227 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%226, %227, %226) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %40 = "aie.core"(%8) ({
      %218 = "arith.constant"() <{value = 0 : index}> : () -> index
      %219 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %220 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%218, %219, %220) ({
      ^bb0(%arg30: index):
        %221 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %222 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%221, %222, %221) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %41 = "aie.core"(%9) ({
      %213 = "arith.constant"() <{value = 0 : index}> : () -> index
      %214 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %215 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%213, %214, %215) ({
      ^bb0(%arg29: index):
        %216 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %217 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%216, %217, %216) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %42 = "aie.core"(%10) ({
      %208 = "arith.constant"() <{value = 0 : index}> : () -> index
      %209 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %210 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%208, %209, %210) ({
      ^bb0(%arg28: index):
        %211 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %212 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%211, %212, %211) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %43 = "aie.core"(%11) ({
      %203 = "arith.constant"() <{value = 0 : index}> : () -> index
      %204 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %205 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%203, %204, %205) ({
      ^bb0(%arg27: index):
        %206 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %207 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%206, %207, %206) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %44 = "aie.core"(%12) ({
      %197 = "arith.constant"() <{value = 0 : index}> : () -> index
      %198 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %199 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%197, %198, %199) ({
      ^bb0(%arg26: index):
        %200 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %201 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        %202 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c1, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%200, %201, %202) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c1, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %45 = "aie.core"(%13) ({
      %192 = "arith.constant"() <{value = 0 : index}> : () -> index
      %193 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %194 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%192, %193, %194) ({
      ^bb0(%arg25: index):
        %195 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %196 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%195, %196, %195) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %46 = "aie.core"(%14) ({
      %187 = "arith.constant"() <{value = 0 : index}> : () -> index
      %188 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %189 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%187, %188, %189) ({
      ^bb0(%arg24: index):
        %190 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %191 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%190, %191, %190) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %47 = "aie.core"(%15) ({
      %182 = "arith.constant"() <{value = 0 : index}> : () -> index
      %183 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %184 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%182, %183, %184) ({
      ^bb0(%arg23: index):
        %185 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %186 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%185, %186, %185) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %48 = "aie.core"(%16) ({
      %177 = "arith.constant"() <{value = 0 : index}> : () -> index
      %178 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %179 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%177, %178, %179) ({
      ^bb0(%arg22: index):
        %180 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %181 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%180, %181, %180) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %49 = "aie.core"(%17) ({
      %172 = "arith.constant"() <{value = 0 : index}> : () -> index
      %173 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %174 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%172, %173, %174) ({
      ^bb0(%arg21: index):
        %175 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %176 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%175, %176, %175) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %50 = "aie.core"(%18) ({
      %167 = "arith.constant"() <{value = 0 : index}> : () -> index
      %168 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %169 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%167, %168, %169) ({
      ^bb0(%arg20: index):
        %170 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %171 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%170, %171, %170) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %51 = "aie.core"(%19) ({
      %162 = "arith.constant"() <{value = 0 : index}> : () -> index
      %163 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %164 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%162, %163, %164) ({
      ^bb0(%arg19: index):
        %165 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %166 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%165, %166, %165) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %52 = "aie.core"(%20) ({
      %156 = "arith.constant"() <{value = 0 : index}> : () -> index
      %157 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %158 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%156, %157, %158) ({
      ^bb0(%arg18: index):
        %159 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %160 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        %161 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c2, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%159, %160, %161) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c2, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %53 = "aie.core"(%21) ({
      %151 = "arith.constant"() <{value = 0 : index}> : () -> index
      %152 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %153 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%151, %152, %153) ({
      ^bb0(%arg17: index):
        %154 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %155 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%154, %155, %154) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %54 = "aie.core"(%22) ({
      %146 = "arith.constant"() <{value = 0 : index}> : () -> index
      %147 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %148 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%146, %147, %148) ({
      ^bb0(%arg16: index):
        %149 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %150 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%149, %150, %149) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %55 = "aie.core"(%23) ({
      %141 = "arith.constant"() <{value = 0 : index}> : () -> index
      %142 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %143 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%141, %142, %143) ({
      ^bb0(%arg15: index):
        %144 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %145 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%144, %145, %144) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %56 = "aie.core"(%24) ({
      %136 = "arith.constant"() <{value = 0 : index}> : () -> index
      %137 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %138 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%136, %137, %138) ({
      ^bb0(%arg14: index):
        %139 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %140 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%139, %140, %139) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %57 = "aie.core"(%25) ({
      %131 = "arith.constant"() <{value = 0 : index}> : () -> index
      %132 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %133 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%131, %132, %133) ({
      ^bb0(%arg13: index):
        %134 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %135 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%134, %135, %134) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %58 = "aie.core"(%26) ({
      %126 = "arith.constant"() <{value = 0 : index}> : () -> index
      %127 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %128 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%126, %127, %128) ({
      ^bb0(%arg12: index):
        %129 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %130 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%129, %130, %129) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %59 = "aie.core"(%27) ({
      %121 = "arith.constant"() <{value = 0 : index}> : () -> index
      %122 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %123 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%121, %122, %123) ({
      ^bb0(%arg11: index):
        %124 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %125 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%124, %125, %124) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %60 = "aie.core"(%28) ({
      %115 = "arith.constant"() <{value = 0 : index}> : () -> index
      %116 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %117 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%115, %116, %117) ({
      ^bb0(%arg10: index):
        %118 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %119 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        %120 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c3, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%118, %119, %120) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c3, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %61 = "aie.core"(%29) ({
      %110 = "arith.constant"() <{value = 0 : index}> : () -> index
      %111 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %112 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%110, %111, %112) ({
      ^bb0(%arg9: index):
        %113 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %114 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%113, %114, %113) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %62 = "aie.core"(%30) ({
      %105 = "arith.constant"() <{value = 0 : index}> : () -> index
      %106 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %107 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%105, %106, %107) ({
      ^bb0(%arg8: index):
        %108 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %109 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%108, %109, %108) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %63 = "aie.core"(%31) ({
      %100 = "arith.constant"() <{value = 0 : index}> : () -> index
      %101 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %102 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%100, %101, %102) ({
      ^bb0(%arg7: index):
        %103 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %104 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%103, %104, %103) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %64 = "aie.core"(%32) ({
      %95 = "arith.constant"() <{value = 0 : index}> : () -> index
      %96 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %97 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%95, %96, %97) ({
      ^bb0(%arg6: index):
        %98 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %99 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%98, %99, %98) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %65 = "aie.core"(%33) ({
      %90 = "arith.constant"() <{value = 0 : index}> : () -> index
      %91 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %92 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%90, %91, %92) ({
      ^bb0(%arg5: index):
        %93 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %94 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%93, %94, %93) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %66 = "aie.core"(%34) ({
      %85 = "arith.constant"() <{value = 0 : index}> : () -> index
      %86 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %87 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%85, %86, %87) ({
      ^bb0(%arg4: index):
        %88 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %89 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%88, %89, %88) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %67 = "aie.core"(%35) ({
      %80 = "arith.constant"() <{value = 0 : index}> : () -> index
      %81 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %82 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%80, %81, %82) ({
      ^bb0(%arg3: index):
        %83 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %84 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%83, %84, %83) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.runtime_sequence"() <{sym_name = "seq"}> ({
    ^bb0(%arg0: memref<1024xi8>, %arg1: memref<1024xi8>, %arg2: memref<1024xi8>):
      %68 = "aiex.dma_configure_task_for"() <{alloc = @inA_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %69 = "aiex.dma_configure_task_for"() <{alloc = @inB_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %70 = "aiex.dma_configure_task_for"() <{alloc = @outC_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %71 = "aiex.dma_configure_task_for"() <{alloc = @inA_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %72 = "aiex.dma_configure_task_for"() <{alloc = @inB_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %73 = "aiex.dma_configure_task_for"() <{alloc = @outC_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %74 = "aiex.dma_configure_task_for"() <{alloc = @inA_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %75 = "aiex.dma_configure_task_for"() <{alloc = @inB_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %76 = "aiex.dma_configure_task_for"() <{alloc = @outC_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %77 = "aiex.dma_configure_task_for"() <{alloc = @inA_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %78 = "aiex.dma_configure_task_for"() <{alloc = @inB_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %79 = "aiex.dma_configure_task_for"() <{alloc = @outC_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%68) : (index) -> ()
      "aiex.dma_start_task"(%69) : (index) -> ()
      "aiex.dma_start_task"(%70) : (index) -> ()
      "aiex.dma_start_task"(%71) : (index) -> ()
      "aiex.dma_start_task"(%72) : (index) -> ()
      "aiex.dma_start_task"(%73) : (index) -> ()
      "aiex.dma_start_task"(%74) : (index) -> ()
      "aiex.dma_start_task"(%75) : (index) -> ()
      "aiex.dma_start_task"(%76) : (index) -> ()
      "aiex.dma_start_task"(%77) : (index) -> ()
      "aiex.dma_start_task"(%78) : (index) -> ()
      "aiex.dma_start_task"(%79) : (index) -> ()
      "aiex.dma_await_task"(%68) : (index) -> ()
      "aiex.dma_await_task"(%69) : (index) -> ()
      "aiex.dma_await_task"(%70) : (index) -> ()
      "aiex.dma_await_task"(%71) : (index) -> ()
      "aiex.dma_await_task"(%72) : (index) -> ()
      "aiex.dma_await_task"(%73) : (index) -> ()
      "aiex.dma_await_task"(%74) : (index) -> ()
      "aiex.dma_await_task"(%75) : (index) -> ()
      "aiex.dma_await_task"(%76) : (index) -> ()
      "aiex.dma_await_task"(%77) : (index) -> ()
      "aiex.dma_await_task"(%78) : (index) -> ()
      "aiex.dma_await_task"(%79) : (index) -> ()
    }) : () -> ()
    "aie.end"() : () -> ()
  }) : () -> ()
}) : () -> ()

