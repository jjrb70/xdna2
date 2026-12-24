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
    %9 = "aie.tile"() <{col = 1 : i32, row = 2 : i32}> : () -> index
    %10 = "aie.tile"() <{col = 1 : i32, row = 3 : i32}> : () -> index
    %11 = "aie.tile"() <{col = 1 : i32, row = 4 : i32}> : () -> index
    %12 = "aie.tile"() <{col = 1 : i32, row = 5 : i32}> : () -> index
    %13 = "aie.tile"() <{col = 1 : i32, row = 6 : i32}> : () -> index
    %14 = "aie.tile"() <{col = 2 : i32, row = 2 : i32}> : () -> index
    %15 = "aie.tile"() <{col = 2 : i32, row = 3 : i32}> : () -> index
    %16 = "aie.tile"() <{col = 2 : i32, row = 4 : i32}> : () -> index
    %17 = "aie.tile"() <{col = 2 : i32, row = 5 : i32}> : () -> index
    %18 = "aie.tile"() <{col = 2 : i32, row = 6 : i32}> : () -> index
    %19 = "aie.tile"() <{col = 3 : i32, row = 2 : i32}> : () -> index
    %20 = "aie.tile"() <{col = 3 : i32, row = 3 : i32}> : () -> index
    %21 = "aie.tile"() <{col = 3 : i32, row = 4 : i32}> : () -> index
    %22 = "aie.tile"() <{col = 3 : i32, row = 5 : i32}> : () -> index
    %23 = "aie.tile"() <{col = 3 : i32, row = 6 : i32}> : () -> index
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c0"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c0"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%4, %0) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c0"}> : (index, index) -> ()
    "aie.objectfifo"(%1, %9, %10, %11, %12, %13) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c1"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%1, %9, %10, %11, %12, %13) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c1"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%9, %1) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c1"}> : (index, index) -> ()
    "aie.objectfifo"(%2, %14, %15, %16, %17, %18) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c2"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%2, %14, %15, %16, %17, %18) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c2"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%14, %2) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c2"}> : (index, index) -> ()
    "aie.objectfifo"(%3, %19, %20, %21, %22, %23) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c3"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%3, %19, %20, %21, %22, %23) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c3"}> : (index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%19, %3) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c3"}> : (index, index) -> ()
    %24 = "aie.core"(%4) ({
      %154 = "arith.constant"() <{value = 0 : index}> : () -> index
      %155 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %156 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%154, %155, %156) ({
      ^bb0(%arg22: index):
        %157 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %158 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        %159 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c0, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%157, %158, %159) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c0, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %25 = "aie.core"(%5) ({
      %149 = "arith.constant"() <{value = 0 : index}> : () -> index
      %150 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %151 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%149, %150, %151) ({
      ^bb0(%arg21: index):
        %152 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %153 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%152, %153, %152) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %26 = "aie.core"(%6) ({
      %144 = "arith.constant"() <{value = 0 : index}> : () -> index
      %145 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %146 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%144, %145, %146) ({
      ^bb0(%arg20: index):
        %147 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %148 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%147, %148, %147) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %27 = "aie.core"(%7) ({
      %139 = "arith.constant"() <{value = 0 : index}> : () -> index
      %140 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %141 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%139, %140, %141) ({
      ^bb0(%arg19: index):
        %142 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %143 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%142, %143, %142) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %28 = "aie.core"(%8) ({
      %134 = "arith.constant"() <{value = 0 : index}> : () -> index
      %135 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %136 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%134, %135, %136) ({
      ^bb0(%arg18: index):
        %137 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %138 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%137, %138, %137) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %29 = "aie.core"(%9) ({
      %128 = "arith.constant"() <{value = 0 : index}> : () -> index
      %129 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %130 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%128, %129, %130) ({
      ^bb0(%arg17: index):
        %131 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %132 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        %133 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c1, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%131, %132, %133) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c1, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %30 = "aie.core"(%10) ({
      %123 = "arith.constant"() <{value = 0 : index}> : () -> index
      %124 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %125 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%123, %124, %125) ({
      ^bb0(%arg16: index):
        %126 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %127 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%126, %127, %126) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %31 = "aie.core"(%11) ({
      %118 = "arith.constant"() <{value = 0 : index}> : () -> index
      %119 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %120 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%118, %119, %120) ({
      ^bb0(%arg15: index):
        %121 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %122 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%121, %122, %121) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %32 = "aie.core"(%12) ({
      %113 = "arith.constant"() <{value = 0 : index}> : () -> index
      %114 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %115 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%113, %114, %115) ({
      ^bb0(%arg14: index):
        %116 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %117 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%116, %117, %116) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %33 = "aie.core"(%13) ({
      %108 = "arith.constant"() <{value = 0 : index}> : () -> index
      %109 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %110 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%108, %109, %110) ({
      ^bb0(%arg13: index):
        %111 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %112 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%111, %112, %111) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %34 = "aie.core"(%14) ({
      %102 = "arith.constant"() <{value = 0 : index}> : () -> index
      %103 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %104 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%102, %103, %104) ({
      ^bb0(%arg12: index):
        %105 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %106 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        %107 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c2, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%105, %106, %107) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c2, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %35 = "aie.core"(%15) ({
      %97 = "arith.constant"() <{value = 0 : index}> : () -> index
      %98 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %99 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%97, %98, %99) ({
      ^bb0(%arg11: index):
        %100 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %101 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%100, %101, %100) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %36 = "aie.core"(%16) ({
      %92 = "arith.constant"() <{value = 0 : index}> : () -> index
      %93 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %94 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%92, %93, %94) ({
      ^bb0(%arg10: index):
        %95 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %96 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%95, %96, %95) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %37 = "aie.core"(%17) ({
      %87 = "arith.constant"() <{value = 0 : index}> : () -> index
      %88 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %89 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%87, %88, %89) ({
      ^bb0(%arg9: index):
        %90 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %91 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%90, %91, %90) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %38 = "aie.core"(%18) ({
      %82 = "arith.constant"() <{value = 0 : index}> : () -> index
      %83 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %84 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%82, %83, %84) ({
      ^bb0(%arg8: index):
        %85 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %86 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%85, %86, %85) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %39 = "aie.core"(%19) ({
      %76 = "arith.constant"() <{value = 0 : index}> : () -> index
      %77 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %78 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%76, %77, %78) ({
      ^bb0(%arg7: index):
        %79 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %80 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        %81 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c3, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%79, %80, %81) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c3, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %40 = "aie.core"(%20) ({
      %71 = "arith.constant"() <{value = 0 : index}> : () -> index
      %72 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %73 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%71, %72, %73) ({
      ^bb0(%arg6: index):
        %74 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %75 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%74, %75, %74) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %41 = "aie.core"(%21) ({
      %66 = "arith.constant"() <{value = 0 : index}> : () -> index
      %67 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %68 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%66, %67, %68) ({
      ^bb0(%arg5: index):
        %69 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %70 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%69, %70, %69) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %42 = "aie.core"(%22) ({
      %61 = "arith.constant"() <{value = 0 : index}> : () -> index
      %62 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %63 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%61, %62, %63) ({
      ^bb0(%arg4: index):
        %64 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %65 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%64, %65, %64) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %43 = "aie.core"(%23) ({
      %56 = "arith.constant"() <{value = 0 : index}> : () -> index
      %57 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %58 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%56, %57, %58) ({
      ^bb0(%arg3: index):
        %59 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %60 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%59, %60, %59) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.runtime_sequence"() <{sym_name = "seq"}> ({
    ^bb0(%arg0: memref<1024xi8>, %arg1: memref<1024xi8>, %arg2: memref<1024xi8>):
      %44 = "aiex.dma_configure_task_for"() <{alloc = @inA_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %45 = "aiex.dma_configure_task_for"() <{alloc = @inB_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %46 = "aiex.dma_configure_task_for"() <{alloc = @outC_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %47 = "aiex.dma_configure_task_for"() <{alloc = @inA_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %48 = "aiex.dma_configure_task_for"() <{alloc = @inB_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %49 = "aiex.dma_configure_task_for"() <{alloc = @outC_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %50 = "aiex.dma_configure_task_for"() <{alloc = @inA_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %51 = "aiex.dma_configure_task_for"() <{alloc = @inB_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %52 = "aiex.dma_configure_task_for"() <{alloc = @outC_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %53 = "aiex.dma_configure_task_for"() <{alloc = @inA_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %54 = "aiex.dma_configure_task_for"() <{alloc = @inB_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %55 = "aiex.dma_configure_task_for"() <{alloc = @outC_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%44) : (index) -> ()
      "aiex.dma_start_task"(%45) : (index) -> ()
      "aiex.dma_start_task"(%46) : (index) -> ()
      "aiex.dma_start_task"(%47) : (index) -> ()
      "aiex.dma_start_task"(%48) : (index) -> ()
      "aiex.dma_start_task"(%49) : (index) -> ()
      "aiex.dma_start_task"(%50) : (index) -> ()
      "aiex.dma_start_task"(%51) : (index) -> ()
      "aiex.dma_start_task"(%52) : (index) -> ()
      "aiex.dma_start_task"(%53) : (index) -> ()
      "aiex.dma_start_task"(%54) : (index) -> ()
      "aiex.dma_start_task"(%55) : (index) -> ()
      "aiex.dma_await_task"(%44) : (index) -> ()
      "aiex.dma_await_task"(%45) : (index) -> ()
      "aiex.dma_await_task"(%46) : (index) -> ()
      "aiex.dma_await_task"(%47) : (index) -> ()
      "aiex.dma_await_task"(%48) : (index) -> ()
      "aiex.dma_await_task"(%49) : (index) -> ()
      "aiex.dma_await_task"(%50) : (index) -> ()
      "aiex.dma_await_task"(%51) : (index) -> ()
      "aiex.dma_await_task"(%52) : (index) -> ()
      "aiex.dma_await_task"(%53) : (index) -> ()
      "aiex.dma_await_task"(%54) : (index) -> ()
      "aiex.dma_await_task"(%55) : (index) -> ()
    }) : () -> ()
    "aie.end"() : () -> ()
  }) : () -> ()
}) : () -> ()

