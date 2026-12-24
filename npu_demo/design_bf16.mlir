module {
  aie.device(npu2) {
    func.func private @bench_mac(memref<256xf16>, memref<256xf16>, memref<256xf16>) attributes {link_with = "int8_kernel.o"}
    %shim_noc_tile_0_0 = aie.tile(0, 0)
    %shim_noc_tile_1_0 = aie.tile(1, 0)
    %shim_noc_tile_2_0 = aie.tile(2, 0)
    %shim_noc_tile_3_0 = aie.tile(3, 0)
    %shim_noc_tile_4_0 = aie.tile(4, 0)
    %shim_noc_tile_5_0 = aie.tile(5, 0)
    %shim_noc_tile_6_0 = aie.tile(6, 0)
    %shim_noc_tile_7_0 = aie.tile(7, 0)
    %tile_0_2 = aie.tile(0, 2)
    %tile_0_3 = aie.tile(0, 3)
    %tile_0_4 = aie.tile(0, 4)
    %tile_0_5 = aie.tile(0, 5)
    %tile_1_2 = aie.tile(1, 2)
    %tile_1_3 = aie.tile(1, 3)
    %tile_1_4 = aie.tile(1, 4)
    %tile_1_5 = aie.tile(1, 5)
    %tile_2_2 = aie.tile(2, 2)
    %tile_2_3 = aie.tile(2, 3)
    %tile_2_4 = aie.tile(2, 4)
    %tile_2_5 = aie.tile(2, 5)
    %tile_3_2 = aie.tile(3, 2)
    %tile_3_3 = aie.tile(3, 3)
    %tile_3_4 = aie.tile(3, 4)
    %tile_3_5 = aie.tile(3, 5)
    %tile_4_2 = aie.tile(4, 2)
    %tile_4_3 = aie.tile(4, 3)
    %tile_4_4 = aie.tile(4, 4)
    %tile_4_5 = aie.tile(4, 5)
    %tile_5_2 = aie.tile(5, 2)
    %tile_5_3 = aie.tile(5, 3)
    %tile_5_4 = aie.tile(5, 4)
    %tile_5_5 = aie.tile(5, 5)
    %tile_6_2 = aie.tile(6, 2)
    %tile_6_3 = aie.tile(6, 3)
    %tile_6_4 = aie.tile(6, 4)
    %tile_6_5 = aie.tile(6, 5)
    %tile_7_2 = aie.tile(7, 2)
    %tile_7_3 = aie.tile(7, 3)
    %tile_7_4 = aie.tile(7, 4)
    %tile_7_5 = aie.tile(7, 5)
    aie.objectfifo @inA_c0(%shim_noc_tile_0_0, {%tile_0_2, %tile_0_3, %tile_0_4, %tile_0_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c0(%shim_noc_tile_0_0, {%tile_0_2, %tile_0_3, %tile_0_4, %tile_0_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c0(%tile_0_2, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c1(%shim_noc_tile_1_0, {%tile_1_2, %tile_1_3, %tile_1_4, %tile_1_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c1(%shim_noc_tile_1_0, {%tile_1_2, %tile_1_3, %tile_1_4, %tile_1_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c1(%tile_1_2, {%shim_noc_tile_1_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c2(%shim_noc_tile_2_0, {%tile_2_2, %tile_2_3, %tile_2_4, %tile_2_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c2(%shim_noc_tile_2_0, {%tile_2_2, %tile_2_3, %tile_2_4, %tile_2_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c2(%tile_2_2, {%shim_noc_tile_2_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c3(%shim_noc_tile_3_0, {%tile_3_2, %tile_3_3, %tile_3_4, %tile_3_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c3(%shim_noc_tile_3_0, {%tile_3_2, %tile_3_3, %tile_3_4, %tile_3_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c3(%tile_3_2, {%shim_noc_tile_3_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c4(%shim_noc_tile_4_0, {%tile_4_2, %tile_4_3, %tile_4_4, %tile_4_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c4(%shim_noc_tile_4_0, {%tile_4_2, %tile_4_3, %tile_4_4, %tile_4_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c4(%tile_4_2, {%shim_noc_tile_4_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c5(%shim_noc_tile_5_0, {%tile_5_2, %tile_5_3, %tile_5_4, %tile_5_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c5(%shim_noc_tile_5_0, {%tile_5_2, %tile_5_3, %tile_5_4, %tile_5_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c5(%tile_5_2, {%shim_noc_tile_5_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c6(%shim_noc_tile_6_0, {%tile_6_2, %tile_6_3, %tile_6_4, %tile_6_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c6(%shim_noc_tile_6_0, {%tile_6_2, %tile_6_3, %tile_6_4, %tile_6_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c6(%tile_6_2, {%shim_noc_tile_6_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inA_c7(%shim_noc_tile_7_0, {%tile_7_2, %tile_7_3, %tile_7_4, %tile_7_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @inB_c7(%shim_noc_tile_7_0, {%tile_7_2, %tile_7_3, %tile_7_4, %tile_7_5}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    aie.objectfifo @outC_c7(%tile_7_2, {%shim_noc_tile_7_0}, 2 : i32) : !aie.objectfifo<memref<256xf16>>  
    %core_0_2 = aie.core(%tile_0_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c0(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c0(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c0(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c1(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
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
        %0 = aie.objectfifo.acquire @inA_c1(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c1(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c1(Consume, 1)
        aie.objectfifo.release @inB_c1(Consume, 1)
      }
      aie.end
    }
    %core_2_2 = aie.core(%tile_2_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c2(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c2(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c2(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @outC_c2(Produce, 1)
        aie.objectfifo.release @inA_c2(Consume, 1)
        aie.objectfifo.release @inB_c2(Consume, 1)
      }
      aie.end
    }
    %core_2_3 = aie.core(%tile_2_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c2(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c2(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c2(Consume, 1)
        aie.objectfifo.release @inB_c2(Consume, 1)
      }
      aie.end
    }
    %core_2_4 = aie.core(%tile_2_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c2(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c2(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c2(Consume, 1)
        aie.objectfifo.release @inB_c2(Consume, 1)
      }
      aie.end
    }
    %core_2_5 = aie.core(%tile_2_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c2(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c2(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c2(Consume, 1)
        aie.objectfifo.release @inB_c2(Consume, 1)
      }
      aie.end
    }
    %core_3_2 = aie.core(%tile_3_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c3(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c3(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c3(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @outC_c3(Produce, 1)
        aie.objectfifo.release @inA_c3(Consume, 1)
        aie.objectfifo.release @inB_c3(Consume, 1)
      }
      aie.end
    }
    %core_3_3 = aie.core(%tile_3_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c3(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c3(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c3(Consume, 1)
        aie.objectfifo.release @inB_c3(Consume, 1)
      }
      aie.end
    }
    %core_3_4 = aie.core(%tile_3_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c3(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c3(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c3(Consume, 1)
        aie.objectfifo.release @inB_c3(Consume, 1)
      }
      aie.end
    }
    %core_3_5 = aie.core(%tile_3_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c3(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c3(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c3(Consume, 1)
        aie.objectfifo.release @inB_c3(Consume, 1)
      }
      aie.end
    }
    %core_4_2 = aie.core(%tile_4_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c4(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c4(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c4(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @outC_c4(Produce, 1)
        aie.objectfifo.release @inA_c4(Consume, 1)
        aie.objectfifo.release @inB_c4(Consume, 1)
      }
      aie.end
    }
    %core_4_3 = aie.core(%tile_4_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c4(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c4(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c4(Consume, 1)
        aie.objectfifo.release @inB_c4(Consume, 1)
      }
      aie.end
    }
    %core_4_4 = aie.core(%tile_4_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c4(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c4(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c4(Consume, 1)
        aie.objectfifo.release @inB_c4(Consume, 1)
      }
      aie.end
    }
    %core_4_5 = aie.core(%tile_4_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c4(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c4(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c4(Consume, 1)
        aie.objectfifo.release @inB_c4(Consume, 1)
      }
      aie.end
    }
    %core_5_2 = aie.core(%tile_5_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c5(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c5(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c5(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @outC_c5(Produce, 1)
        aie.objectfifo.release @inA_c5(Consume, 1)
        aie.objectfifo.release @inB_c5(Consume, 1)
      }
      aie.end
    }
    %core_5_3 = aie.core(%tile_5_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c5(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c5(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c5(Consume, 1)
        aie.objectfifo.release @inB_c5(Consume, 1)
      }
      aie.end
    }
    %core_5_4 = aie.core(%tile_5_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c5(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c5(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c5(Consume, 1)
        aie.objectfifo.release @inB_c5(Consume, 1)
      }
      aie.end
    }
    %core_5_5 = aie.core(%tile_5_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c5(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c5(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c5(Consume, 1)
        aie.objectfifo.release @inB_c5(Consume, 1)
      }
      aie.end
    }
    %core_6_2 = aie.core(%tile_6_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c6(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c6(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c6(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @outC_c6(Produce, 1)
        aie.objectfifo.release @inA_c6(Consume, 1)
        aie.objectfifo.release @inB_c6(Consume, 1)
      }
      aie.end
    }
    %core_6_3 = aie.core(%tile_6_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c6(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c6(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c6(Consume, 1)
        aie.objectfifo.release @inB_c6(Consume, 1)
      }
      aie.end
    }
    %core_6_4 = aie.core(%tile_6_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c6(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c6(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c6(Consume, 1)
        aie.objectfifo.release @inB_c6(Consume, 1)
      }
      aie.end
    }
    %core_6_5 = aie.core(%tile_6_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c6(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c6(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c6(Consume, 1)
        aie.objectfifo.release @inB_c6(Consume, 1)
      }
      aie.end
    }
    %core_7_2 = aie.core(%tile_7_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c7(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c7(Consume, 1) : memref<256xf16>
        %2 = aie.objectfifo.acquire @outC_c7(Produce, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %2) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @outC_c7(Produce, 1)
        aie.objectfifo.release @inA_c7(Consume, 1)
        aie.objectfifo.release @inB_c7(Consume, 1)
      }
      aie.end
    }
    %core_7_3 = aie.core(%tile_7_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c7(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c7(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c7(Consume, 1)
        aie.objectfifo.release @inB_c7(Consume, 1)
      }
      aie.end
    }
    %core_7_4 = aie.core(%tile_7_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c7(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c7(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c7(Consume, 1)
        aie.objectfifo.release @inB_c7(Consume, 1)
      }
      aie.end
    }
    %core_7_5 = aie.core(%tile_7_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inA_c7(Consume, 1) : memref<256xf16>
        %1 = aie.objectfifo.acquire @inB_c7(Consume, 1) : memref<256xf16>
        func.call @bench_mac(%0, %1, %0) : (memref<256xf16>, memref<256xf16>, memref<256xf16>) -> ()
        aie.objectfifo.release @inA_c7(Consume, 1)
        aie.objectfifo.release @inB_c7(Consume, 1)
      }
      aie.end
    }
    aie.runtime_sequence @seq(%arg0: memref<2048xf16>, %arg1: memref<2048xf16>, %arg2: memref<2048xf16>) {
      %0 = aiex.dma_configure_task_for @inA_c0 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %1 = aiex.dma_configure_task_for @inB_c0 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %2 = aiex.dma_configure_task_for @outC_c0 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 0 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %3 = aiex.dma_configure_task_for @inA_c1 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %4 = aiex.dma_configure_task_for @inB_c1 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %5 = aiex.dma_configure_task_for @outC_c1 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 256 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %6 = aiex.dma_configure_task_for @inA_c2 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 512 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %7 = aiex.dma_configure_task_for @inB_c2 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 512 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %8 = aiex.dma_configure_task_for @outC_c2 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 512 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %9 = aiex.dma_configure_task_for @inA_c3 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 768 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %10 = aiex.dma_configure_task_for @inB_c3 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 768 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %11 = aiex.dma_configure_task_for @outC_c3 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 768 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %12 = aiex.dma_configure_task_for @inA_c4 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 1024 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %13 = aiex.dma_configure_task_for @inB_c4 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 1024 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %14 = aiex.dma_configure_task_for @outC_c4 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 1024 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %15 = aiex.dma_configure_task_for @inA_c5 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 1280 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %16 = aiex.dma_configure_task_for @inB_c5 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 1280 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %17 = aiex.dma_configure_task_for @outC_c5 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 1280 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %18 = aiex.dma_configure_task_for @inA_c6 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 1536 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %19 = aiex.dma_configure_task_for @inB_c6 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 1536 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %20 = aiex.dma_configure_task_for @outC_c6 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 1536 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %21 = aiex.dma_configure_task_for @inA_c7 {
        aie.dma_bd(%arg0 : memref<2048xf16> offset = 1792 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %22 = aiex.dma_configure_task_for @inB_c7 {
        aie.dma_bd(%arg1 : memref<2048xf16> offset = 1792 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %23 = aiex.dma_configure_task_for @outC_c7 {
        aie.dma_bd(%arg2 : memref<2048xf16> offset = 1792 len = 256 sizes = [1, 1, 1, 256] strides = [0, 0, 0, 1])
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
      aiex.dma_start_task(%12)
      aiex.dma_start_task(%13)
      aiex.dma_start_task(%14)
      aiex.dma_start_task(%15)
      aiex.dma_start_task(%16)
      aiex.dma_start_task(%17)
      aiex.dma_start_task(%18)
      aiex.dma_start_task(%19)
      aiex.dma_start_task(%20)
      aiex.dma_start_task(%21)
      aiex.dma_start_task(%22)
      aiex.dma_start_task(%23)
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
      aiex.dma_await_task(%12)
      aiex.dma_await_task(%13)
      aiex.dma_await_task(%14)
      aiex.dma_await_task(%15)
      aiex.dma_await_task(%16)
      aiex.dma_await_task(%17)
      aiex.dma_await_task(%18)
      aiex.dma_await_task(%19)
      aiex.dma_await_task(%20)
      aiex.dma_await_task(%21)
      aiex.dma_await_task(%22)
      aiex.dma_await_task(%23)
    }
  }
}

