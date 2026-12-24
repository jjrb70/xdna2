module {
  aie.device(npu2) {
    func.func private @bench_mac(memref<256xi8>, memref<256xi8>, memref<256xi8>) attributes {link_with = "int8_kernel.o"}
    %shim_noc_tile_0_0 = aie.tile(0, 0)
    %shim_noc_tile_1_0 = aie.tile(1, 0)
    %tile_0_2 = aie.tile(0, 2)
    %tile_0_3 = aie.tile(0, 3)
    %tile_0_4 = aie.tile(0, 4)
    %tile_0_5 = aie.tile(0, 5)
    %tile_1_2 = aie.tile(1, 2)
    %tile_1_3 = aie.tile(1, 3)
    %tile_1_4 = aie.tile(1, 4)
    %tile_1_5 = aie.tile(1, 5)
    aie.objectfifo @inA_c0(%shim_noc_tile_0_0, {%tile_0_2, %tile_0_3, %tile_0_4, %tile_0_5}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inB_c0(%shim_noc_tile_0_0, {%tile_0_2, %tile_0_3, %tile_0_4, %tile_0_5}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @outC_c0(%tile_0_2, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inA_c1(%shim_noc_tile_1_0, {%tile_1_2, %tile_1_3, %tile_1_4, %tile_1_5}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inB_c1(%shim_noc_tile_1_0, {%tile_1_2, %tile_1_3, %tile_1_4, %tile_1_5}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @outC_c1(%tile_1_2, {%shim_noc_tile_1_0}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    %core_0_2 = aie.core(%tile_0_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xi8>
        %2 = aie.objectfifo.acquire @outC_c0(Produce, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @outC_c0(Produce, 1)
        aie.objectfifo.release @inA_c0(Consume, 1)
        aie.objectfifo.release @inB_c0(Consume, 1)
      }
      aie.end
    }
    %core_0_3 = aie.core(%tile_0_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %0) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA_c0(Consume, 1)
        aie.objectfifo.release @inB_c0(Consume, 1)
      }
      aie.end
    }
    %core_0_4 = aie.core(%tile_0_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %0) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA_c0(Consume, 1)
        aie.objectfifo.release @inB_c0(Consume, 1)
      }
      aie.end
    }
    %core_0_5 = aie.core(%tile_0_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %0) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA_c0(Consume, 1)
        aie.objectfifo.release @inB_c0(Consume, 1)
      }
      aie.end
    }
    %core_1_2 = aie.core(%tile_1_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xi8>
        %2 = aie.objectfifo.acquire @outC_c1(Produce, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @outC_c1(Produce, 1)
        aie.objectfifo.release @inA_c1(Consume, 1)
        aie.objectfifo.release @inB_c1(Consume, 1)
      }
      aie.end
    }
    %core_1_3 = aie.core(%tile_1_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %0) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA_c1(Consume, 1)
        aie.objectfifo.release @inB_c1(Consume, 1)
      }
      aie.end
    }
    %core_1_4 = aie.core(%tile_1_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %0) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA_c1(Consume, 1)
        aie.objectfifo.release @inB_c1(Consume, 1)
      }
      aie.end
    }
    %core_1_5 = aie.core(%tile_1_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %0) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA_c1(Consume, 1)
        aie.objectfifo.release @inB_c1(Consume, 1)
      }
      aie.end
    }
    aie.runtime_sequence @seq(%arg0: memref<512xi8>, %arg1: memref<512xi8>, %arg2: memref<512xi8>) {
      %0 = aiex.dma_configure_task_for @inA_c0 {
        aie.dma_bd(%arg0 : memref<512xi8> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %1 = aiex.dma_configure_task_for @inB_c0 {
        aie.dma_bd(%arg1 : memref<512xi8> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %2 = aiex.dma_configure_task_for @outC_c0 {
        aie.dma_bd(%arg2 : memref<512xi8> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %3 = aiex.dma_configure_task_for @inA_c1 {
        aie.dma_bd(%arg0 : memref<512xi8> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %4 = aiex.dma_configure_task_for @inB_c1 {
        aie.dma_bd(%arg1 : memref<512xi8> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %5 = aiex.dma_configure_task_for @outC_c1 {
        aie.dma_bd(%arg2 : memref<512xi8> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      aiex.dma_start_task(%0)
      aiex.dma_start_task(%1)
      aiex.dma_start_task(%2)
      aiex.dma_start_task(%3)
      aiex.dma_start_task(%4)
      aiex.dma_start_task(%5)
      aiex.dma_await_task(%0)
      aiex.dma_await_task(%1)
      aiex.dma_await_task(%2)
      aiex.dma_await_task(%3)
      aiex.dma_await_task(%4)
      aiex.dma_await_task(%5)
    }
  }
}

