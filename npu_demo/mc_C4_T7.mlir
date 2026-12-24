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
    %11 = "aie.tile"() <{col = 1 : i32, row = 2 : i32}> : () -> index
    %12 = "aie.tile"() <{col = 1 : i32, row = 3 : i32}> : () -> index
    %13 = "aie.tile"() <{col = 1 : i32, row = 4 : i32}> : () -> index
    %14 = "aie.tile"() <{col = 1 : i32, row = 5 : i32}> : () -> index
    %15 = "aie.tile"() <{col = 1 : i32, row = 6 : i32}> : () -> index
    %16 = "aie.tile"() <{col = 1 : i32, row = 7 : i32}> : () -> index
    %17 = "aie.tile"() <{col = 1 : i32, row = 8 : i32}> : () -> index
    %18 = "aie.tile"() <{col = 2 : i32, row = 2 : i32}> : () -> index
    %19 = "aie.tile"() <{col = 2 : i32, row = 3 : i32}> : () -> index
    %20 = "aie.tile"() <{col = 2 : i32, row = 4 : i32}> : () -> index
    %21 = "aie.tile"() <{col = 2 : i32, row = 5 : i32}> : () -> index
    %22 = "aie.tile"() <{col = 2 : i32, row = 6 : i32}> : () -> index
    %23 = "aie.tile"() <{col = 2 : i32, row = 7 : i32}> : () -> index
    %24 = "aie.tile"() <{col = 2 : i32, row = 8 : i32}> : () -> index
    %25 = "aie.tile"() <{col = 3 : i32, row = 2 : i32}> : () -> index
    %26 = "aie.tile"() <{col = 3 : i32, row = 3 : i32}> : () -> index
    %27 = "aie.tile"() <{col = 3 : i32, row = 4 : i32}> : () -> index
    %28 = "aie.tile"() <{col = 3 : i32, row = 5 : i32}> : () -> index
    %29 = "aie.tile"() <{col = 3 : i32, row = 6 : i32}> : () -> index
    %30 = "aie.tile"() <{col = 3 : i32, row = 7 : i32}> : () -> index
    %31 = "aie.tile"() <{col = 3 : i32, row = 8 : i32}> : () -> index
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8, %9, %10) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c0"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8, %9, %10) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c0"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%4, %0) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c0"}> : (index, index) -> ()
    "aie.objectfifo"(%1, %11, %12, %13, %14, %15, %16, %17) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c1"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%1, %11, %12, %13, %14, %15, %16, %17) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c1"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%11, %1) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c1"}> : (index, index) -> ()
    "aie.objectfifo"(%2, %18, %19, %20, %21, %22, %23, %24) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c2"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%2, %18, %19, %20, %21, %22, %23, %24) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c2"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%18, %2) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c2"}> : (index, index) -> ()
    "aie.objectfifo"(%3, %25, %26, %27, %28, %29, %30, %31) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c3"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%3, %25, %26, %27, %28, %29, %30, %31) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c3"}> : (index, index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%25, %3) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c3"}> : (index, index) -> ()
    %32 = "aie.core"(%4) ({
      %210 = "arith.constant"() <{value = 0 : index}> : () -> index
      %211 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %212 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%210, %211, %212) ({
      ^bb0(%arg30: index):
        %213 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %214 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        %215 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c0, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%213, %214, %215) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c0, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %33 = "aie.core"(%5) ({
      %205 = "arith.constant"() <{value = 0 : index}> : () -> index
      %206 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %207 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%205, %206, %207) ({
      ^bb0(%arg29: index):
        %208 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %209 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%208, %209, %208) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %34 = "aie.core"(%6) ({
      %200 = "arith.constant"() <{value = 0 : index}> : () -> index
      %201 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %202 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%200, %201, %202) ({
      ^bb0(%arg28: index):
        %203 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %204 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%203, %204, %203) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %35 = "aie.core"(%7) ({
      %195 = "arith.constant"() <{value = 0 : index}> : () -> index
      %196 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %197 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%195, %196, %197) ({
      ^bb0(%arg27: index):
        %198 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %199 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%198, %199, %198) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %36 = "aie.core"(%8) ({
      %190 = "arith.constant"() <{value = 0 : index}> : () -> index
      %191 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %192 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%190, %191, %192) ({
      ^bb0(%arg26: index):
        %193 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %194 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%193, %194, %193) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %37 = "aie.core"(%9) ({
      %185 = "arith.constant"() <{value = 0 : index}> : () -> index
      %186 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %187 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%185, %186, %187) ({
      ^bb0(%arg25: index):
        %188 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %189 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%188, %189, %188) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %38 = "aie.core"(%10) ({
      %180 = "arith.constant"() <{value = 0 : index}> : () -> index
      %181 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %182 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%180, %181, %182) ({
      ^bb0(%arg24: index):
        %183 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %184 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%183, %184, %183) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %39 = "aie.core"(%11) ({
      %174 = "arith.constant"() <{value = 0 : index}> : () -> index
      %175 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %176 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%174, %175, %176) ({
      ^bb0(%arg23: index):
        %177 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %178 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        %179 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c1, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%177, %178, %179) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c1, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %40 = "aie.core"(%12) ({
      %169 = "arith.constant"() <{value = 0 : index}> : () -> index
      %170 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %171 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%169, %170, %171) ({
      ^bb0(%arg22: index):
        %172 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %173 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%172, %173, %172) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %41 = "aie.core"(%13) ({
      %164 = "arith.constant"() <{value = 0 : index}> : () -> index
      %165 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %166 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%164, %165, %166) ({
      ^bb0(%arg21: index):
        %167 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %168 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%167, %168, %167) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %42 = "aie.core"(%14) ({
      %159 = "arith.constant"() <{value = 0 : index}> : () -> index
      %160 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %161 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%159, %160, %161) ({
      ^bb0(%arg20: index):
        %162 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %163 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%162, %163, %162) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %43 = "aie.core"(%15) ({
      %154 = "arith.constant"() <{value = 0 : index}> : () -> index
      %155 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %156 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%154, %155, %156) ({
      ^bb0(%arg19: index):
        %157 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %158 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%157, %158, %157) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %44 = "aie.core"(%16) ({
      %149 = "arith.constant"() <{value = 0 : index}> : () -> index
      %150 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %151 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%149, %150, %151) ({
      ^bb0(%arg18: index):
        %152 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %153 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%152, %153, %152) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %45 = "aie.core"(%17) ({
      %144 = "arith.constant"() <{value = 0 : index}> : () -> index
      %145 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %146 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%144, %145, %146) ({
      ^bb0(%arg17: index):
        %147 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %148 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%147, %148, %147) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %46 = "aie.core"(%18) ({
      %138 = "arith.constant"() <{value = 0 : index}> : () -> index
      %139 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %140 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%138, %139, %140) ({
      ^bb0(%arg16: index):
        %141 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %142 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        %143 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c2, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%141, %142, %143) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c2, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %47 = "aie.core"(%19) ({
      %133 = "arith.constant"() <{value = 0 : index}> : () -> index
      %134 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %135 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%133, %134, %135) ({
      ^bb0(%arg15: index):
        %136 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %137 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%136, %137, %136) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %48 = "aie.core"(%20) ({
      %128 = "arith.constant"() <{value = 0 : index}> : () -> index
      %129 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %130 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%128, %129, %130) ({
      ^bb0(%arg14: index):
        %131 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %132 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%131, %132, %131) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %49 = "aie.core"(%21) ({
      %123 = "arith.constant"() <{value = 0 : index}> : () -> index
      %124 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %125 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%123, %124, %125) ({
      ^bb0(%arg13: index):
        %126 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %127 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%126, %127, %126) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %50 = "aie.core"(%22) ({
      %118 = "arith.constant"() <{value = 0 : index}> : () -> index
      %119 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %120 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%118, %119, %120) ({
      ^bb0(%arg12: index):
        %121 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %122 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%121, %122, %121) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %51 = "aie.core"(%23) ({
      %113 = "arith.constant"() <{value = 0 : index}> : () -> index
      %114 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %115 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%113, %114, %115) ({
      ^bb0(%arg11: index):
        %116 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %117 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%116, %117, %116) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %52 = "aie.core"(%24) ({
      %108 = "arith.constant"() <{value = 0 : index}> : () -> index
      %109 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %110 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%108, %109, %110) ({
      ^bb0(%arg10: index):
        %111 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %112 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%111, %112, %111) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %53 = "aie.core"(%25) ({
      %102 = "arith.constant"() <{value = 0 : index}> : () -> index
      %103 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %104 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%102, %103, %104) ({
      ^bb0(%arg9: index):
        %105 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %106 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        %107 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c3, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%105, %106, %107) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c3, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %54 = "aie.core"(%26) ({
      %97 = "arith.constant"() <{value = 0 : index}> : () -> index
      %98 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %99 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%97, %98, %99) ({
      ^bb0(%arg8: index):
        %100 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %101 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%100, %101, %100) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %55 = "aie.core"(%27) ({
      %92 = "arith.constant"() <{value = 0 : index}> : () -> index
      %93 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %94 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%92, %93, %94) ({
      ^bb0(%arg7: index):
        %95 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %96 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%95, %96, %95) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %56 = "aie.core"(%28) ({
      %87 = "arith.constant"() <{value = 0 : index}> : () -> index
      %88 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %89 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%87, %88, %89) ({
      ^bb0(%arg6: index):
        %90 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %91 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%90, %91, %90) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %57 = "aie.core"(%29) ({
      %82 = "arith.constant"() <{value = 0 : index}> : () -> index
      %83 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %84 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%82, %83, %84) ({
      ^bb0(%arg5: index):
        %85 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %86 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%85, %86, %85) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %58 = "aie.core"(%30) ({
      %77 = "arith.constant"() <{value = 0 : index}> : () -> index
      %78 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %79 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%77, %78, %79) ({
      ^bb0(%arg4: index):
        %80 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %81 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%80, %81, %80) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %59 = "aie.core"(%31) ({
      %72 = "arith.constant"() <{value = 0 : index}> : () -> index
      %73 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %74 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%72, %73, %74) ({
      ^bb0(%arg3: index):
        %75 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %76 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%75, %76, %75) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.runtime_sequence"() <{sym_name = "seq"}> ({
    ^bb0(%arg0: memref<1024xi8>, %arg1: memref<1024xi8>, %arg2: memref<1024xi8>):
      %60 = "aiex.dma_configure_task_for"() <{alloc = @inA_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %61 = "aiex.dma_configure_task_for"() <{alloc = @inB_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %62 = "aiex.dma_configure_task_for"() <{alloc = @outC_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %63 = "aiex.dma_configure_task_for"() <{alloc = @inA_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %64 = "aiex.dma_configure_task_for"() <{alloc = @inB_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %65 = "aiex.dma_configure_task_for"() <{alloc = @outC_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %66 = "aiex.dma_configure_task_for"() <{alloc = @inA_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %67 = "aiex.dma_configure_task_for"() <{alloc = @inB_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %68 = "aiex.dma_configure_task_for"() <{alloc = @outC_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %69 = "aiex.dma_configure_task_for"() <{alloc = @inA_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %70 = "aiex.dma_configure_task_for"() <{alloc = @inB_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %71 = "aiex.dma_configure_task_for"() <{alloc = @outC_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%60) : (index) -> ()
      "aiex.dma_start_task"(%61) : (index) -> ()
      "aiex.dma_start_task"(%62) : (index) -> ()
      "aiex.dma_start_task"(%63) : (index) -> ()
      "aiex.dma_start_task"(%64) : (index) -> ()
      "aiex.dma_start_task"(%65) : (index) -> ()
      "aiex.dma_start_task"(%66) : (index) -> ()
      "aiex.dma_start_task"(%67) : (index) -> ()
      "aiex.dma_start_task"(%68) : (index) -> ()
      "aiex.dma_start_task"(%69) : (index) -> ()
      "aiex.dma_start_task"(%70) : (index) -> ()
      "aiex.dma_start_task"(%71) : (index) -> ()
      "aiex.dma_await_task"(%60) : (index) -> ()
      "aiex.dma_await_task"(%61) : (index) -> ()
      "aiex.dma_await_task"(%62) : (index) -> ()
      "aiex.dma_await_task"(%63) : (index) -> ()
      "aiex.dma_await_task"(%64) : (index) -> ()
      "aiex.dma_await_task"(%65) : (index) -> ()
      "aiex.dma_await_task"(%66) : (index) -> ()
      "aiex.dma_await_task"(%67) : (index) -> ()
      "aiex.dma_await_task"(%68) : (index) -> ()
      "aiex.dma_await_task"(%69) : (index) -> ()
      "aiex.dma_await_task"(%70) : (index) -> ()
      "aiex.dma_await_task"(%71) : (index) -> ()
    }) : () -> ()
    "aie.end"() : () -> ()
  }) : () -> ()
}) : () -> ()

