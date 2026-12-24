"""Minimales IRON-Design-Script: lädt unseren kompilierten aiec-Kernel
als external_func und mapt ihn auf einen aie2p-Compute-Tile.

Basiert auf vadd_int32_placed.py aber angepasst für npu2 (aie2p / Strix).
"""
import sys
import numpy as np
from aie.dialects.aie import *
from aie.dialects.aiex import *
from aie.extras.context import mlir_mod_ctx
from aie.helpers.dialects.scf import _for as range_

N = 256
COL = 0
COMPUTE_ROW = 2

def build(dev):
    @device(dev)
    def device_body():
        t_ty = np.ndarray[(N,), np.dtype[np.int32]]
        vadd_fn = external_func(
            "aiec_vadd",
            inputs=[t_ty, t_ty, t_ty],
            link_with="aiec_kernel.o",
        )
        shim = tile(COL, 0)
        compute = tile(COL, COMPUTE_ROW)
        inA = object_fifo("inA", shim, compute, 2, t_ty)
        inB = object_fifo("inB", shim, compute, 2, t_ty)
        outC = object_fifo("outC", compute, shim, 2, t_ty)

        @core(compute)
        def _():
            for _ in range_(sys.maxsize):
                a = inA.acquire(ObjectFifoPort.Consume, 1)
                b = inB.acquire(ObjectFifoPort.Consume, 1)
                c = outC.acquire(ObjectFifoPort.Produce, 1)
                vadd_fn(a, b, c)
                inA.release(ObjectFifoPort.Consume, 1)
                inB.release(ObjectFifoPort.Consume, 1)
                outC.release(ObjectFifoPort.Produce, 1)

        @runtime_sequence(t_ty, t_ty, t_ty)
        def sequence(A, B, C):
            ta = shim_dma_single_bd_task(inA, A, sizes=[1, 1, 1, N], issue_token=True)
            tb = shim_dma_single_bd_task(inB, B, sizes=[1, 1, 1, N], issue_token=True)
            tc = shim_dma_single_bd_task(outC, C, sizes=[1, 1, 1, N], issue_token=True)
            dma_start_task(ta, tb, tc)
            dma_await_task(ta, tb, tc)

with mlir_mod_ctx() as ctx:
    build(AIEDevice.npu2)
    print(ctx.module)
