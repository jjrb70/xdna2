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
    %10 = "aie.tile"() <{col = 1 : i32, row = 2 : i32}> : () -> index
    %11 = "aie.tile"() <{col = 1 : i32, row = 3 : i32}> : () -> index
    %12 = "aie.tile"() <{col = 1 : i32, row = 4 : i32}> : () -> index
    %13 = "aie.tile"() <{col = 1 : i32, row = 5 : i32}> : () -> index
    %14 = "aie.tile"() <{col = 1 : i32, row = 6 : i32}> : () -> index
    %15 = "aie.tile"() <{col = 1 : i32, row = 7 : i32}> : () -> index
    %16 = "aie.tile"() <{col = 2 : i32, row = 2 : i32}> : () -> index
    %17 = "aie.tile"() <{col = 2 : i32, row = 3 : i32}> : () -> index
    %18 = "aie.tile"() <{col = 2 : i32, row = 4 : i32}> : () -> index
    %19 = "aie.tile"() <{col = 2 : i32, row = 5 : i32}> : () -> index
    %20 = "aie.tile"() <{col = 2 : i32, row = 6 : i32}> : () -> index
    %21 = "aie.tile"() <{col = 2 : i32, row = 7 : i32}> : () -> index
    %22 = "aie.tile"() <{col = 3 : i32, row = 2 : i32}> : () -> index
    %23 = "aie.tile"() <{col = 3 : i32, row = 3 : i32}> : () -> index
    %24 = "aie.tile"() <{col = 3 : i32, row = 4 : i32}> : () -> index
    %25 = "aie.tile"() <{col = 3 : i32, row = 5 : i32}> : () -> index
    %26 = "aie.tile"() <{col = 3 : i32, row = 6 : i32}> : () -> index
    %27 = "aie.tile"() <{col = 3 : i32, row = 7 : i32}> : () -> index
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8, %9) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c0"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%0, %4, %5, %6, %7, %8, %9) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c0"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%4, %0) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c0"}> : (index, index) -> ()
    "aie.objectfifo"(%1, %10, %11, %12, %13, %14, %15) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c1"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%1, %10, %11, %12, %13, %14, %15) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c1"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%10, %1) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c1"}> : (index, index) -> ()
    "aie.objectfifo"(%2, %16, %17, %18, %19, %20, %21) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c2"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%2, %16, %17, %18, %19, %20, %21) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c2"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%16, %2) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c2"}> : (index, index) -> ()
    "aie.objectfifo"(%3, %22, %23, %24, %25, %26, %27) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inA_c3"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%3, %22, %23, %24, %25, %26, %27) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[], [], [], [], [], []]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "inB_c3"}> : (index, index, index, index, index, index, index) -> ()
    "aie.objectfifo"(%22, %3) <{dimensionsFromStreamPerConsumer = #aie<bd_dim_layout_array_array[[]]>, dimensionsToStream = #aie<bd_dim_layout_array[]>, disable_synchronization = false, elemNumber = 2 : i32, elemType = !aie.objectfifo<memref<256xi8>>, plio = false, sym_name = "outC_c3"}> : (index, index) -> ()
    %28 = "aie.core"(%4) ({
      %182 = "arith.constant"() <{value = 0 : index}> : () -> index
      %183 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %184 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%182, %183, %184) ({
      ^bb0(%arg26: index):
        %185 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %186 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        %187 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c0, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%185, %186, %187) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c0, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %29 = "aie.core"(%5) ({
      %177 = "arith.constant"() <{value = 0 : index}> : () -> index
      %178 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %179 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%177, %178, %179) ({
      ^bb0(%arg25: index):
        %180 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %181 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%180, %181, %180) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %30 = "aie.core"(%6) ({
      %172 = "arith.constant"() <{value = 0 : index}> : () -> index
      %173 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %174 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%172, %173, %174) ({
      ^bb0(%arg24: index):
        %175 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %176 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%175, %176, %175) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %31 = "aie.core"(%7) ({
      %167 = "arith.constant"() <{value = 0 : index}> : () -> index
      %168 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %169 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%167, %168, %169) ({
      ^bb0(%arg23: index):
        %170 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %171 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%170, %171, %170) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %32 = "aie.core"(%8) ({
      %162 = "arith.constant"() <{value = 0 : index}> : () -> index
      %163 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %164 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%162, %163, %164) ({
      ^bb0(%arg22: index):
        %165 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %166 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%165, %166, %165) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %33 = "aie.core"(%9) ({
      %157 = "arith.constant"() <{value = 0 : index}> : () -> index
      %158 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %159 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%157, %158, %159) ({
      ^bb0(%arg21: index):
        %160 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c0, port = 1 : i32}> : () -> memref<256xi8>
        %161 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c0, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%160, %161, %160) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c0, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %34 = "aie.core"(%10) ({
      %151 = "arith.constant"() <{value = 0 : index}> : () -> index
      %152 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %153 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%151, %152, %153) ({
      ^bb0(%arg20: index):
        %154 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %155 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        %156 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c1, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%154, %155, %156) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c1, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %35 = "aie.core"(%11) ({
      %146 = "arith.constant"() <{value = 0 : index}> : () -> index
      %147 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %148 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%146, %147, %148) ({
      ^bb0(%arg19: index):
        %149 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %150 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%149, %150, %149) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %36 = "aie.core"(%12) ({
      %141 = "arith.constant"() <{value = 0 : index}> : () -> index
      %142 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %143 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%141, %142, %143) ({
      ^bb0(%arg18: index):
        %144 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %145 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%144, %145, %144) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %37 = "aie.core"(%13) ({
      %136 = "arith.constant"() <{value = 0 : index}> : () -> index
      %137 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %138 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%136, %137, %138) ({
      ^bb0(%arg17: index):
        %139 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %140 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%139, %140, %139) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %38 = "aie.core"(%14) ({
      %131 = "arith.constant"() <{value = 0 : index}> : () -> index
      %132 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %133 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%131, %132, %133) ({
      ^bb0(%arg16: index):
        %134 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %135 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%134, %135, %134) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %39 = "aie.core"(%15) ({
      %126 = "arith.constant"() <{value = 0 : index}> : () -> index
      %127 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %128 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%126, %127, %128) ({
      ^bb0(%arg15: index):
        %129 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c1, port = 1 : i32}> : () -> memref<256xi8>
        %130 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c1, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%129, %130, %129) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c1, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %40 = "aie.core"(%16) ({
      %120 = "arith.constant"() <{value = 0 : index}> : () -> index
      %121 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %122 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%120, %121, %122) ({
      ^bb0(%arg14: index):
        %123 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %124 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        %125 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c2, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%123, %124, %125) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c2, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %41 = "aie.core"(%17) ({
      %115 = "arith.constant"() <{value = 0 : index}> : () -> index
      %116 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %117 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%115, %116, %117) ({
      ^bb0(%arg13: index):
        %118 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %119 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%118, %119, %118) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %42 = "aie.core"(%18) ({
      %110 = "arith.constant"() <{value = 0 : index}> : () -> index
      %111 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %112 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%110, %111, %112) ({
      ^bb0(%arg12: index):
        %113 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %114 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%113, %114, %113) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %43 = "aie.core"(%19) ({
      %105 = "arith.constant"() <{value = 0 : index}> : () -> index
      %106 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %107 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%105, %106, %107) ({
      ^bb0(%arg11: index):
        %108 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %109 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%108, %109, %108) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %44 = "aie.core"(%20) ({
      %100 = "arith.constant"() <{value = 0 : index}> : () -> index
      %101 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %102 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%100, %101, %102) ({
      ^bb0(%arg10: index):
        %103 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %104 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%103, %104, %103) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %45 = "aie.core"(%21) ({
      %95 = "arith.constant"() <{value = 0 : index}> : () -> index
      %96 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %97 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%95, %96, %97) ({
      ^bb0(%arg9: index):
        %98 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c2, port = 1 : i32}> : () -> memref<256xi8>
        %99 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c2, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%98, %99, %98) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c2, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %46 = "aie.core"(%22) ({
      %89 = "arith.constant"() <{value = 0 : index}> : () -> index
      %90 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %91 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%89, %90, %91) ({
      ^bb0(%arg8: index):
        %92 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %93 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        %94 = "aie.objectfifo.acquire"() <{objFifo_name = @outC_c3, port = 0 : i32}> : () -> memref<256xi8>
        "func.call"(%92, %93, %94) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @outC_c3, port = 0 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %47 = "aie.core"(%23) ({
      %84 = "arith.constant"() <{value = 0 : index}> : () -> index
      %85 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %86 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%84, %85, %86) ({
      ^bb0(%arg7: index):
        %87 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %88 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%87, %88, %87) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %48 = "aie.core"(%24) ({
      %79 = "arith.constant"() <{value = 0 : index}> : () -> index
      %80 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %81 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%79, %80, %81) ({
      ^bb0(%arg6: index):
        %82 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %83 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%82, %83, %82) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %49 = "aie.core"(%25) ({
      %74 = "arith.constant"() <{value = 0 : index}> : () -> index
      %75 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %76 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%74, %75, %76) ({
      ^bb0(%arg5: index):
        %77 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %78 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%77, %78, %77) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %50 = "aie.core"(%26) ({
      %69 = "arith.constant"() <{value = 0 : index}> : () -> index
      %70 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %71 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%69, %70, %71) ({
      ^bb0(%arg4: index):
        %72 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %73 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%72, %73, %72) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    %51 = "aie.core"(%27) ({
      %64 = "arith.constant"() <{value = 0 : index}> : () -> index
      %65 = "arith.constant"() <{value = 9223372036854775807 : index}> : () -> index
      %66 = "arith.constant"() <{value = 1 : index}> : () -> index
      "scf.for"(%64, %65, %66) ({
      ^bb0(%arg3: index):
        %67 = "aie.objectfifo.acquire"() <{objFifo_name = @inA_c3, port = 1 : i32}> : () -> memref<256xi8>
        %68 = "aie.objectfifo.acquire"() <{objFifo_name = @inB_c3, port = 1 : i32}> : () -> memref<256xi8>
        "func.call"(%67, %68, %67) <{callee = @bench_mac}> : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inA_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "aie.objectfifo.release"() <{objFifo_name = @inB_c3, port = 1 : i32, size = 1 : i32}> : () -> ()
        "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "aie.end"() : () -> ()
    }) : (index) -> index
    "aie.runtime_sequence"() <{sym_name = "seq"}> ({
    ^bb0(%arg0: memref<1024xi8>, %arg1: memref<1024xi8>, %arg2: memref<1024xi8>):
      %52 = "aiex.dma_configure_task_for"() <{alloc = @inA_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %53 = "aiex.dma_configure_task_for"() <{alloc = @inB_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %54 = "aiex.dma_configure_task_for"() <{alloc = @outC_c0, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 0 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %55 = "aiex.dma_configure_task_for"() <{alloc = @inA_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %56 = "aiex.dma_configure_task_for"() <{alloc = @inB_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %57 = "aiex.dma_configure_task_for"() <{alloc = @outC_c1, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 256 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %58 = "aiex.dma_configure_task_for"() <{alloc = @inA_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %59 = "aiex.dma_configure_task_for"() <{alloc = @inB_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %60 = "aiex.dma_configure_task_for"() <{alloc = @outC_c2, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 512 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %61 = "aiex.dma_configure_task_for"() <{alloc = @inA_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg0) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %62 = "aiex.dma_configure_task_for"() <{alloc = @inB_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg1) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      %63 = "aiex.dma_configure_task_for"() <{alloc = @outC_c3, issue_token = true, repeat_count = 0 : i32}> ({
        "aie.dma_bd"(%arg2) <{burst_length = 0 : i32, operandSegmentSizes = array<i32: 1, 0, 0, 0, 0, 0>, static_len = 256 : i32, static_offset = 768 : i32, static_sizes = array<i64: 1, 1, 1, 256>, static_strides = array<i64: 0, 0, 0, 1>}> : (memref<1024xi8>) -> ()
        "aie.end"() : () -> ()
      }) : () -> index
      "aiex.dma_start_task"(%52) : (index) -> ()
      "aiex.dma_start_task"(%53) : (index) -> ()
      "aiex.dma_start_task"(%54) : (index) -> ()
      "aiex.dma_start_task"(%55) : (index) -> ()
      "aiex.dma_start_task"(%56) : (index) -> ()
      "aiex.dma_start_task"(%57) : (index) -> ()
      "aiex.dma_start_task"(%58) : (index) -> ()
      "aiex.dma_start_task"(%59) : (index) -> ()
      "aiex.dma_start_task"(%60) : (index) -> ()
      "aiex.dma_start_task"(%61) : (index) -> ()
      "aiex.dma_start_task"(%62) : (index) -> ()
      "aiex.dma_start_task"(%63) : (index) -> ()
      "aiex.dma_await_task"(%52) : (index) -> ()
      "aiex.dma_await_task"(%53) : (index) -> ()
      "aiex.dma_await_task"(%54) : (index) -> ()
      "aiex.dma_await_task"(%55) : (index) -> ()
      "aiex.dma_await_task"(%56) : (index) -> ()
      "aiex.dma_await_task"(%57) : (index) -> ()
      "aiex.dma_await_task"(%58) : (index) -> ()
      "aiex.dma_await_task"(%59) : (index) -> ()
      "aiex.dma_await_task"(%60) : (index) -> ()
      "aiex.dma_await_task"(%61) : (index) -> ()
      "aiex.dma_await_task"(%62) : (index) -> ()
      "aiex.dma_await_task"(%63) : (index) -> ()
    }) : () -> ()
    "aie.end"() : () -> ()
  }) : () -> ()
}) : () -> ()

