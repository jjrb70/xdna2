module {
  aie.device(npu2) {
    func.func private @bench_mac(memref<32768xi8>, memref<1024xi8>, memref<32xi8>) attributes {link_with = "int8_kernel.o"}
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
    aie.objectfifo @inW_c0(%shim_noc_tile_0_0, {%tile_0_2, %tile_0_3, %tile_0_4, %tile_0_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c1(%shim_noc_tile_1_0, {%tile_1_2, %tile_1_3, %tile_1_4, %tile_1_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c2(%shim_noc_tile_2_0, {%tile_2_2, %tile_2_3, %tile_2_4, %tile_2_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c3(%shim_noc_tile_3_0, {%tile_3_2, %tile_3_3, %tile_3_4, %tile_3_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c4(%shim_noc_tile_4_0, {%tile_4_2, %tile_4_3, %tile_4_4, %tile_4_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c5(%shim_noc_tile_5_0, {%tile_5_2, %tile_5_3, %tile_5_4, %tile_5_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c6(%shim_noc_tile_6_0, {%tile_6_2, %tile_6_3, %tile_6_4, %tile_6_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inW_c7(%shim_noc_tile_7_0, {%tile_7_2, %tile_7_3, %tile_7_4, %tile_7_5}, 1 : i32) : !aie.objectfifo<memref<32768xi8>>  
    aie.objectfifo @inX_c0(%shim_noc_tile_0_0, {%tile_0_2, %tile_0_3, %tile_0_4, %tile_0_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c1(%shim_noc_tile_1_0, {%tile_1_2, %tile_1_3, %tile_1_4, %tile_1_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c2(%shim_noc_tile_2_0, {%tile_2_2, %tile_2_3, %tile_2_4, %tile_2_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c3(%shim_noc_tile_3_0, {%tile_3_2, %tile_3_3, %tile_3_4, %tile_3_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c4(%shim_noc_tile_4_0, {%tile_4_2, %tile_4_3, %tile_4_4, %tile_4_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c5(%shim_noc_tile_5_0, {%tile_5_2, %tile_5_3, %tile_5_4, %tile_5_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c6(%shim_noc_tile_6_0, {%tile_6_2, %tile_6_3, %tile_6_4, %tile_6_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @inX_c7(%shim_noc_tile_7_0, {%tile_7_2, %tile_7_3, %tile_7_4, %tile_7_5}, 2 : i32) : !aie.objectfifo<memref<1024xi8>>  
    aie.objectfifo @outY_c0(%tile_0_2, {%shim_noc_tile_0_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c1(%tile_1_2, {%shim_noc_tile_1_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c2(%tile_2_2, {%shim_noc_tile_2_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c3(%tile_3_2, {%shim_noc_tile_3_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c4(%tile_4_2, {%shim_noc_tile_4_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c5(%tile_5_2, {%shim_noc_tile_5_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c6(%tile_6_2, {%shim_noc_tile_6_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @outY_c7(%tile_7_2, {%shim_noc_tile_7_0}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c0_r1(%tile_0_3, {%tile_0_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c0_r2(%tile_0_4, {%tile_0_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c0_r3(%tile_0_5, {%tile_0_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c1_r1(%tile_1_3, {%tile_1_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c1_r2(%tile_1_4, {%tile_1_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c1_r3(%tile_1_5, {%tile_1_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c2_r1(%tile_2_3, {%tile_2_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c2_r2(%tile_2_4, {%tile_2_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c2_r3(%tile_2_5, {%tile_2_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c3_r1(%tile_3_3, {%tile_3_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c3_r2(%tile_3_4, {%tile_3_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c3_r3(%tile_3_5, {%tile_3_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c4_r1(%tile_4_3, {%tile_4_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c4_r2(%tile_4_4, {%tile_4_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c4_r3(%tile_4_5, {%tile_4_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c5_r1(%tile_5_3, {%tile_5_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c5_r2(%tile_5_4, {%tile_5_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c5_r3(%tile_5_5, {%tile_5_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c6_r1(%tile_6_3, {%tile_6_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c6_r2(%tile_6_4, {%tile_6_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c6_r3(%tile_6_5, {%tile_6_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c7_r1(%tile_7_3, {%tile_7_3}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c7_r2(%tile_7_4, {%tile_7_4}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    aie.objectfifo @sY_c7_r3(%tile_7_5, {%tile_7_5}, 2 : i32) : !aie.objectfifo<memref<32xi8>>  
    %core_0_2 = aie.core(%tile_0_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c0(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c0(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c0(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c0(Produce, 1)
        aie.objectfifo.release @inW_c0(Consume, 1)
        aie.objectfifo.release @inX_c0(Consume, 1)
      }
      aie.end
    }
    %core_0_3 = aie.core(%tile_0_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c0(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c0(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c0_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c0_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c0_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c0_r1(Consume, 1)
        aie.objectfifo.release @inW_c0(Consume, 1)
        aie.objectfifo.release @inX_c0(Consume, 1)
      }
      aie.end
    }
    %core_0_4 = aie.core(%tile_0_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c0(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c0(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c0_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c0_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c0_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c0_r2(Consume, 1)
        aie.objectfifo.release @inW_c0(Consume, 1)
        aie.objectfifo.release @inX_c0(Consume, 1)
      }
      aie.end
    }
    %core_0_5 = aie.core(%tile_0_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c0(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c0(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c0_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c0_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c0_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c0_r3(Consume, 1)
        aie.objectfifo.release @inW_c0(Consume, 1)
        aie.objectfifo.release @inX_c0(Consume, 1)
      }
      aie.end
    }
    %core_1_2 = aie.core(%tile_1_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c1(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c1(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c1(Produce, 1)
        aie.objectfifo.release @inW_c1(Consume, 1)
        aie.objectfifo.release @inX_c1(Consume, 1)
      }
      aie.end
    }
    %core_1_3 = aie.core(%tile_1_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c1(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c1(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c1_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c1_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c1_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c1_r1(Consume, 1)
        aie.objectfifo.release @inW_c1(Consume, 1)
        aie.objectfifo.release @inX_c1(Consume, 1)
      }
      aie.end
    }
    %core_1_4 = aie.core(%tile_1_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c1(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c1(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c1_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c1_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c1_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c1_r2(Consume, 1)
        aie.objectfifo.release @inW_c1(Consume, 1)
        aie.objectfifo.release @inX_c1(Consume, 1)
      }
      aie.end
    }
    %core_1_5 = aie.core(%tile_1_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c1(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c1(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c1_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c1_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c1_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c1_r3(Consume, 1)
        aie.objectfifo.release @inW_c1(Consume, 1)
        aie.objectfifo.release @inX_c1(Consume, 1)
      }
      aie.end
    }
    %core_2_2 = aie.core(%tile_2_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c2(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c2(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c2(Produce, 1)
        aie.objectfifo.release @inW_c2(Consume, 1)
        aie.objectfifo.release @inX_c2(Consume, 1)
      }
      aie.end
    }
    %core_2_3 = aie.core(%tile_2_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c2(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c2(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c2_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c2_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c2_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c2_r1(Consume, 1)
        aie.objectfifo.release @inW_c2(Consume, 1)
        aie.objectfifo.release @inX_c2(Consume, 1)
      }
      aie.end
    }
    %core_2_4 = aie.core(%tile_2_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c2(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c2(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c2_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c2_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c2_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c2_r2(Consume, 1)
        aie.objectfifo.release @inW_c2(Consume, 1)
        aie.objectfifo.release @inX_c2(Consume, 1)
      }
      aie.end
    }
    %core_2_5 = aie.core(%tile_2_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c2(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c2(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c2_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c2_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c2_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c2_r3(Consume, 1)
        aie.objectfifo.release @inW_c2(Consume, 1)
        aie.objectfifo.release @inX_c2(Consume, 1)
      }
      aie.end
    }
    %core_3_2 = aie.core(%tile_3_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c3(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c3(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c3(Produce, 1)
        aie.objectfifo.release @inW_c3(Consume, 1)
        aie.objectfifo.release @inX_c3(Consume, 1)
      }
      aie.end
    }
    %core_3_3 = aie.core(%tile_3_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c3(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c3(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c3_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c3_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c3_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c3_r1(Consume, 1)
        aie.objectfifo.release @inW_c3(Consume, 1)
        aie.objectfifo.release @inX_c3(Consume, 1)
      }
      aie.end
    }
    %core_3_4 = aie.core(%tile_3_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c3(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c3(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c3_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c3_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c3_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c3_r2(Consume, 1)
        aie.objectfifo.release @inW_c3(Consume, 1)
        aie.objectfifo.release @inX_c3(Consume, 1)
      }
      aie.end
    }
    %core_3_5 = aie.core(%tile_3_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c3(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c3(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c3_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c3_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c3_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c3_r3(Consume, 1)
        aie.objectfifo.release @inW_c3(Consume, 1)
        aie.objectfifo.release @inX_c3(Consume, 1)
      }
      aie.end
    }
    %core_4_2 = aie.core(%tile_4_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c4(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c4(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c4(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c4(Produce, 1)
        aie.objectfifo.release @inW_c4(Consume, 1)
        aie.objectfifo.release @inX_c4(Consume, 1)
      }
      aie.end
    }
    %core_4_3 = aie.core(%tile_4_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c4(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c4(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c4_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c4_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c4_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c4_r1(Consume, 1)
        aie.objectfifo.release @inW_c4(Consume, 1)
        aie.objectfifo.release @inX_c4(Consume, 1)
      }
      aie.end
    }
    %core_4_4 = aie.core(%tile_4_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c4(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c4(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c4_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c4_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c4_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c4_r2(Consume, 1)
        aie.objectfifo.release @inW_c4(Consume, 1)
        aie.objectfifo.release @inX_c4(Consume, 1)
      }
      aie.end
    }
    %core_4_5 = aie.core(%tile_4_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c4(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c4(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c4_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c4_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c4_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c4_r3(Consume, 1)
        aie.objectfifo.release @inW_c4(Consume, 1)
        aie.objectfifo.release @inX_c4(Consume, 1)
      }
      aie.end
    }
    %core_5_2 = aie.core(%tile_5_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c5(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c5(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c5(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c5(Produce, 1)
        aie.objectfifo.release @inW_c5(Consume, 1)
        aie.objectfifo.release @inX_c5(Consume, 1)
      }
      aie.end
    }
    %core_5_3 = aie.core(%tile_5_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c5(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c5(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c5_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c5_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c5_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c5_r1(Consume, 1)
        aie.objectfifo.release @inW_c5(Consume, 1)
        aie.objectfifo.release @inX_c5(Consume, 1)
      }
      aie.end
    }
    %core_5_4 = aie.core(%tile_5_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c5(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c5(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c5_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c5_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c5_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c5_r2(Consume, 1)
        aie.objectfifo.release @inW_c5(Consume, 1)
        aie.objectfifo.release @inX_c5(Consume, 1)
      }
      aie.end
    }
    %core_5_5 = aie.core(%tile_5_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c5(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c5(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c5_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c5_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c5_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c5_r3(Consume, 1)
        aie.objectfifo.release @inW_c5(Consume, 1)
        aie.objectfifo.release @inX_c5(Consume, 1)
      }
      aie.end
    }
    %core_6_2 = aie.core(%tile_6_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c6(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c6(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c6(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c6(Produce, 1)
        aie.objectfifo.release @inW_c6(Consume, 1)
        aie.objectfifo.release @inX_c6(Consume, 1)
      }
      aie.end
    }
    %core_6_3 = aie.core(%tile_6_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c6(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c6(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c6_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c6_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c6_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c6_r1(Consume, 1)
        aie.objectfifo.release @inW_c6(Consume, 1)
        aie.objectfifo.release @inX_c6(Consume, 1)
      }
      aie.end
    }
    %core_6_4 = aie.core(%tile_6_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c6(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c6(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c6_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c6_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c6_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c6_r2(Consume, 1)
        aie.objectfifo.release @inW_c6(Consume, 1)
        aie.objectfifo.release @inX_c6(Consume, 1)
      }
      aie.end
    }
    %core_6_5 = aie.core(%tile_6_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c6(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c6(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c6_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c6_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c6_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c6_r3(Consume, 1)
        aie.objectfifo.release @inW_c6(Consume, 1)
        aie.objectfifo.release @inX_c6(Consume, 1)
      }
      aie.end
    }
    %core_7_2 = aie.core(%tile_7_2) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c7(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c7(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @outY_c7(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @outY_c7(Produce, 1)
        aie.objectfifo.release @inW_c7(Consume, 1)
        aie.objectfifo.release @inX_c7(Consume, 1)
      }
      aie.end
    }
    %core_7_3 = aie.core(%tile_7_3) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c7(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c7(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c7_r1(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c7_r1(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c7_r1(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c7_r1(Consume, 1)
        aie.objectfifo.release @inW_c7(Consume, 1)
        aie.objectfifo.release @inX_c7(Consume, 1)
      }
      aie.end
    }
    %core_7_4 = aie.core(%tile_7_4) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c7(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c7(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c7_r2(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c7_r2(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c7_r2(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c7_r2(Consume, 1)
        aie.objectfifo.release @inW_c7(Consume, 1)
        aie.objectfifo.release @inX_c7(Consume, 1)
      }
      aie.end
    }
    %core_7_5 = aie.core(%tile_7_5) {
      %c0 = arith.constant 0 : index
      %c9223372036854775807 = arith.constant 9223372036854775807 : index
      %c1 = arith.constant 1 : index
      scf.for %arg0 = %c0 to %c9223372036854775807 step %c1 {
        %0 = aie.objectfifo.acquire @inW_c7(Consume, 1) : memref<32768xi8>
        %1 = aie.objectfifo.acquire @inX_c7(Consume, 1) : memref<1024xi8>
        %2 = aie.objectfifo.acquire @sY_c7_r3(Produce, 1) : memref<32xi8>
        func.call @bench_mac(%0, %1, %2) : (memref<32768xi8>, memref<1024xi8>, memref<32xi8>) -> ()
        aie.objectfifo.release @sY_c7_r3(Produce, 1)
        %3 = aie.objectfifo.acquire @sY_c7_r3(Consume, 1) : memref<32xi8>
        aie.objectfifo.release @sY_c7_r3(Consume, 1)
        aie.objectfifo.release @inW_c7(Consume, 1)
        aie.objectfifo.release @inX_c7(Consume, 1)
      }
      aie.end
    }
    aie.runtime_sequence @seq(%arg0: memref<262144xi8>, %arg1: memref<8192xi8>, %arg2: memref<256xi8>) {
      %0 = aiex.dma_configure_task_for @inW_c0 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 0 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %1 = aiex.dma_configure_task_for @inX_c0 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 0 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %2 = aiex.dma_configure_task_for @outY_c0 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 0 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %3 = aiex.dma_configure_task_for @inW_c1 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 32768 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %4 = aiex.dma_configure_task_for @inX_c1 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 1024 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %5 = aiex.dma_configure_task_for @outY_c1 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 32 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %6 = aiex.dma_configure_task_for @inW_c2 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 65536 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %7 = aiex.dma_configure_task_for @inX_c2 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 2048 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %8 = aiex.dma_configure_task_for @outY_c2 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 64 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %9 = aiex.dma_configure_task_for @inW_c3 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 98304 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %10 = aiex.dma_configure_task_for @inX_c3 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 3072 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %11 = aiex.dma_configure_task_for @outY_c3 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 96 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %12 = aiex.dma_configure_task_for @inW_c4 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 131072 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %13 = aiex.dma_configure_task_for @inX_c4 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 4096 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %14 = aiex.dma_configure_task_for @outY_c4 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 128 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %15 = aiex.dma_configure_task_for @inW_c5 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 163840 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %16 = aiex.dma_configure_task_for @inX_c5 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 5120 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %17 = aiex.dma_configure_task_for @outY_c5 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 160 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %18 = aiex.dma_configure_task_for @inW_c6 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 196608 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %19 = aiex.dma_configure_task_for @inX_c6 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 6144 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %20 = aiex.dma_configure_task_for @outY_c6 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 192 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %21 = aiex.dma_configure_task_for @inW_c7 {
        aie.dma_bd(%arg0 : memref<262144xi8> offset = 229376 len = 32768 sizes = [1, 1, 1, 32768] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %22 = aiex.dma_configure_task_for @inX_c7 {
        aie.dma_bd(%arg1 : memref<8192xi8> offset = 7168 len = 1024 sizes = [1, 1, 1, 1024] strides = [0, 0, 0, 1])
        aie.end
      } {issue_token = true}
      %23 = aiex.dma_configure_task_for @outY_c7 {
        aie.dma_bd(%arg2 : memref<256xi8> offset = 224 len = 32 sizes = [1, 1, 1, 32] strides = [0, 0, 0, 1])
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

