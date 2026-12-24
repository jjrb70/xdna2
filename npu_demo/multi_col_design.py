"""C Columns × T Compute-Tiles-per-Column parallel auf Strix-NPU.
Pro Column: 1 Shim + T Cores, Broadcast-FIFO von Shim zu allen T Cores.
Ein output pro Column (von Core 0) zurück zu diesem Shim.
"""
import sys, os, numpy as np
from aie.dialects.aie import *
from aie.dialects.aiex import *
from aie.extras.context import mlir_mod_ctx
from aie.helpers.dialects.scf import _for as range_

C = int(os.environ.get("NUM_COLS", "2"))
T = int(os.environ.get("NUM_TILES", "4"))
N = 256

def build(dev):
    @device(dev)
    def body():
        t_ty = np.ndarray[(N,), np.dtype[np.int8]]
        fn = external_func("bench_mac", inputs=[t_ty, t_ty, t_ty],
                           link_with="int8_kernel.o")
        shims = [tile(c, 0) for c in range(C)]
        comps = [[tile(c, 2+r) for r in range(T)] for c in range(C)]

        inA, inB, outC = [], [], []
        for c in range(C):
            inA.append(object_fifo(f"inA_c{c}", shims[c], comps[c], 2, t_ty))
            inB.append(object_fifo(f"inB_c{c}", shims[c], comps[c], 2, t_ty))
            outC.append(object_fifo(f"outC_c{c}", comps[c][0], shims[c], 2, t_ty))

        def make_core(c, r, writes):
            ia, ib, oc = inA[c], inB[c], outC[c]
            @core(comps[c][r])
            def _():
                for _ in range_(sys.maxsize):
                    a = ia.acquire(ObjectFifoPort.Consume, 1)
                    b = ib.acquire(ObjectFifoPort.Consume, 1)
                    if writes:
                        o = oc.acquire(ObjectFifoPort.Produce, 1)
                        fn(a, b, o)
                        oc.release(ObjectFifoPort.Produce, 1)
                    else:
                        fn(a, b, a)
                    ia.release(ObjectFifoPort.Consume, 1)
                    ib.release(ObjectFifoPort.Consume, 1)
        for c in range(C):
            for r in range(T):
                make_core(c, r, writes=(r == 0))

        total = N * C
        big_ty = np.ndarray[(total,), np.dtype[np.int8]]
        @runtime_sequence(big_ty, big_ty, big_ty)
        def seq(A, B, Co):
            tasks = []
            for c in range(C):
                ta = shim_dma_single_bd_task(inA[c], A, offset=N*c, sizes=[1,1,1,N], issue_token=True)
                tb = shim_dma_single_bd_task(inB[c], B, offset=N*c, sizes=[1,1,1,N], issue_token=True)
                tc = shim_dma_single_bd_task(outC[c], Co, offset=N*c, sizes=[1,1,1,N], issue_token=True)
                tasks += [ta, tb, tc]
            dma_start_task(*tasks); dma_await_task(*tasks)

with mlir_mod_ctx() as ctx:
    build(AIEDevice.npu2); print(ctx.module)
