"""K Tiles parallel auf column 0, jede bearbeitet eigenes Chunk."""
import sys, os, numpy as np
from aie.dialects.aie import *
from aie.dialects.aiex import *
from aie.extras.context import mlir_mod_ctx
from aie.helpers.dialects.scf import _for as range_

K = int(os.environ.get("NUM_TILES", "2"))
N = 256  # Elemente pro Tile

def build(dev):
    @device(dev)
    def body():
        t_ty = np.ndarray[(N,), np.dtype[np.int8]]
        fn = external_func("bench_mac", inputs=[t_ty, t_ty, t_ty],
                           link_with="int8_kernel.o")
        shim = tile(0, 0)
        comps = [tile(0, 2 + i) for i in range(K)]
        inA = [object_fifo(f"inA{i}", shim, comps[i], 2, t_ty) for i in range(K)]
        inB = [object_fifo(f"inB{i}", shim, comps[i], 2, t_ty) for i in range(K)]
        outC = [object_fifo(f"outC{i}", comps[i], shim, 2, t_ty) for i in range(K)]
        def make_core(idx):
            ia, ib, oc = inA[idx], inB[idx], outC[idx]
            @core(comps[idx])
            def _():
                for _ in range_(sys.maxsize):
                    a = ia.acquire(ObjectFifoPort.Consume, 1)
                    b = ib.acquire(ObjectFifoPort.Consume, 1)
                    c = oc.acquire(ObjectFifoPort.Produce, 1)
                    fn(a, b, c)
                    ia.release(ObjectFifoPort.Consume, 1)
                    ib.release(ObjectFifoPort.Consume, 1)
                    oc.release(ObjectFifoPort.Produce, 1)
        for i in range(K):
            make_core(i)

        # K chunks input/output in einem großen Buffer
        big_ty = np.ndarray[(N*K,), np.dtype[np.int8]]
        @runtime_sequence(big_ty, big_ty, big_ty)
        def seq(A, B, C):
            tasks = []
            for i in range(K):
                ta = shim_dma_single_bd_task(inA[i], A, offset=N*i, sizes=[1,1,1,N], issue_token=True)
                tb = shim_dma_single_bd_task(inB[i], B, offset=N*i, sizes=[1,1,1,N], issue_token=True)
                tc = shim_dma_single_bd_task(outC[i], C, offset=N*i, sizes=[1,1,1,N], issue_token=True)
                tasks += [ta, tb, tc]
            dma_start_task(*tasks); dma_await_task(*tasks)

with mlir_mod_ctx() as ctx:
    build(AIEDevice.npu2); print(ctx.module)
