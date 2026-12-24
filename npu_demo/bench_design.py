"""Bench: 1024-vmac-chain compute-heavy kernel für TOPS-Messung."""
import sys, numpy as np
from aie.dialects.aie import *
from aie.dialects.aiex import *
from aie.extras.context import mlir_mod_ctx
from aie.helpers.dialects.scf import _for as range_

N = 256
COL, ROW = 0, 2

def build(dev):
    @device(dev)
    def body():
        t_ty = np.ndarray[(N,), np.dtype[np.int16]]
        fn = external_func("bench_mac", inputs=[t_ty, t_ty, t_ty],
                           link_with="bench_kernel.o")
        shim = tile(COL, 0)
        comp = tile(COL, ROW)
        inA = object_fifo("inA", shim, comp, 2, t_ty)
        inB = object_fifo("inB", shim, comp, 2, t_ty)
        outC = object_fifo("outC", comp, shim, 2, t_ty)
        @core(comp)
        def _():
            for _ in range_(sys.maxsize):
                a = inA.acquire(ObjectFifoPort.Consume, 1)
                b = inB.acquire(ObjectFifoPort.Consume, 1)
                c = outC.acquire(ObjectFifoPort.Produce, 1)
                fn(a, b, c)
                inA.release(ObjectFifoPort.Consume, 1)
                inB.release(ObjectFifoPort.Consume, 1)
                outC.release(ObjectFifoPort.Produce, 1)
        @runtime_sequence(t_ty, t_ty, t_ty)
        def seq(A, B, C):
            ta = shim_dma_single_bd_task(inA, A, sizes=[1,1,1,N], issue_token=True)
            tb = shim_dma_single_bd_task(inB, B, sizes=[1,1,1,N], issue_token=True)
            tc = shim_dma_single_bd_task(outC, C, sizes=[1,1,1,N], issue_token=True)
            dma_start_task(ta, tb, tc); dma_await_task(ta, tb, tc)

with mlir_mod_ctx() as ctx:
    build(AIEDevice.npu2); print(ctx.module)
