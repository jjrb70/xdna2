module {
  aie.device(npu2) {
    func.func private @bench_mac(memref<256xi8>, memref<256xi8>, memref<256xi8>) attributes {link_with = "int8_kernel.o"}
    %shim_noc_tile_0_0 = aie.tile(0, 0)
    %tile_0_2 = aie.tile(0, 2)
    %tile_0_3 = aie.tile(0, 3)
    %tile_0_4 = aie.tile(0, 4)
    %tile_0_5 = aie.tile(0, 5)
    aie.objectfifo @inA0(%shim_noc_tile_0_0, {%tile_0_2}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inA1(%shim_noc_tile_0_0, {%tile_0_3}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inA2(%shim_noc_tile_0_0, {%tile_0_4}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inA3(%shim_noc_tile_0_0, {%tile_0_5}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inB0(%shim_noc_tile_0_0, {%tile_0_2}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inB1(%shim_noc_tile_0_0, {%tile_0_3}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inB2(%shim_noc_tile_0_0, {%tile_0_4}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @inB3(%shim_noc_tile_0_0, {%tile_0_5}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @outC0(%tile_0_2, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @outC1(%tile_0_3, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @outC2(%tile_0_4, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    aie.objectfifo @outC3(%tile_0_5, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<256xi8>>  
    %core_0_2 = aie.core(%tile_0_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA0(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB0(Consume, 1) : memref<256xi8>
        %2 = aie.objectfifo.acquire @outC0(Produce, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA0(Consume, 1)
        aie.objectfifo.release @inB0(Consume, 1)
        aie.objectfifo.release @outC0(Produce, 1)
      }
      aie.end
    }
    %core_0_3 = aie.core(%tile_0_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA1(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB1(Consume, 1) : memref<256xi8>
        %2 = aie.objectfifo.acquire @outC1(Produce, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA1(Consume, 1)
        aie.objectfifo.release @inB1(Consume, 1)
        aie.objectfifo.release @outC1(Produce, 1)
      }
      aie.end
    }
    %core_0_4 = aie.core(%tile_0_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA2(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB2(Consume, 1) : memref<256xi8>
        %2 = aie.objectfifo.acquire @outC2(Produce, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA2(Consume, 1)
        aie.objectfifo.release @inB2(Consume, 1)
        aie.objectfifo.release @outC2(Produce, 1)
      }
      aie.end
    }
    %core_0_5 = aie.core(%tile_0_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA3(Consume, 1) : memref<256xi8>
        %1 = aie.objectfifo.acquire @inB3(Consume, 1) : memref<256xi8>
        %2 = aie.objectfifo.acquire @outC3(Produce, 1) : memref<256xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<256xi8>, memref<256xi8>, memref<256xi8>) -> ()
        aie.objectfifo.release @inA3(Consume, 1)
        aie.objectfifo.release @inB3(Consume, 1)
        aie.objectfifo.release @outC3(Produce, 1)
      }
      aie.end
    }
    aie.runtime_sequence @seq(%arg0: memref<1024xi8>, %arg1: memref<1024xi8>, %arg2: memref<1024xi8>) {
      %0 = aiex.dma_configure_task_for @inA0 {
        aie.dma_bd(%arg0 : memref<1024xi8> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %1 = aiex.dma_configure_task_for @inB0 {
        aie.dma_bd(%arg1 : memref<1024xi8> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %2 = aiex.dma_configure_task_for @outC0 {
        aie.dma_bd(%arg2 : memref<1024xi8> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %3 = aiex.dma_configure_task_for @inA1 {
        aie.dma_bd(%arg0 : memref<1024xi8> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %4 = aiex.dma_configure_task_for @inB1 {
        aie.dma_bd(%arg1 : memref<1024xi8> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %5 = aiex.dma_configure_task_for @outC1 {
        aie.dma_bd(%arg2 : memref<1024xi8> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %6 = aiex.dma_configure_task_for @inA2 {
        aie.dma_bd(%arg0 : memref<1024xi8> offset = 512 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %7 = aiex.dma_configure_task_for @inB2 {
        aie.dma_bd(%arg1 : memref<1024xi8> offset = 512 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %8 = aiex.dma_configure_task_for @outC2 {
        aie.dma_bd(%arg2 : memref<1024xi8> offset = 512 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %9 = aiex.dma_configure_task_for @inA3 {
        aie.dma_bd(%arg0 : memref<1024xi8> offset = 768 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %10 = aiex.dma_configure_task_for @inB3 {
        aie.dma_bd(%arg1 : memref<1024xi8> offset = 768 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %11 = aiex.dma_configure_task_for @outC3 {
        aie.dma_bd(%arg2 : memref<1024xi8> offset = 768 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      aiex.dma_start_task(%0)
      aiex.dma_start_task(%1)
      aiex.dma_start_task(%2)
      aiex.dma_start_task(%3)
      aiex.dma_start_task(%4)
      aiex.dma_start_task(%5)
      aiex.dma_start_task(%6)
      aiex.dma_start_task(%7)
      aiex.dma_start_task(%8)
      aiex.dma_start_task(%9)
      aiex.dma_start_task(%10)
      aiex.dma_start_task(%11)
      aiex.dma_await_task(%0)
      aiex.dma_await_task(%1)
      aiex.dma_await_task(%2)
      aiex.dma_await_task(%3)
      aiex.dma_await_task(%4)
      aiex.dma_await_task(%5)
      aiex.dma_await_task(%6)
      aiex.dma_await_task(%7)
      aiex.dma_await_task(%8)
      aiex.dma_await_task(%9)
      aiex.dma_await_task(%10)
      aiex.dma_await_task(%11)
    }
  }
}

