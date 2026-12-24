"""Broadcast-Variante: 1 Input-FIFO → K Compute-Tiles. Alle rechnen parallel die gleiche Arbeit."""
import sys, os, numpy as np
from aie.dialects.aie import *
from aie.dialects.aiex import *
from aie.extras.context import mlir_mod_ctx
from aie.helpers.dialects.scf import _for as range_

K = int(os.environ.get("NUM_TILES", "2"))
N = 256

def build(dev):
    @device(dev)
    def body():
        t_ty = np.ndarray[(N,), np.dtype[np.int8]]
        fn = external_func("bench_mac", inputs=[t_ty, t_ty, t_ty],
                           link_with="int8_kernel.o")
        shim = tile(0, 0)
        comps = [tile(0, 2 + i) for i in range(K)]
        # Broadcast: shim → alle compute tiles
        inA = object_fifo("inA", shim, comps, 2, t_ty)
        inB = object_fifo("inB", shim, comps, 2, t_ty)
        # Fan-in über separate output fifos geht wegen channel limit nur begrenzt.
        # Trick: nur tile 0 schreibt echtes Ergebnis zurück; andere verwerfen.
        # Für Timing-Benchmark reicht EIN output.
        outC = object_fifo("outC", comps[0], shim, 2, t_ty)

        def make_core(idx, writes_out):
            @core(comps[idx])
            def _():
                for _ in range_(sys.maxsize):
                    a = inA.acquire(ObjectFifoPort.Consume, 1)
                    b = inB.acquire(ObjectFifoPort.Consume, 1)
                    if writes_out:
                        c = outC.acquire(ObjectFifoPort.Produce, 1)
                        fn(a, b, c)
                        outC.release(ObjectFifoPort.Produce, 1)
                    else:
                        # Dummy-Output lokal: scratchpad reuse a-buffer (overwrite ok)
                        fn(a, b, a)  # reuse a, verwerfen
                    inA.release(ObjectFifoPort.Consume, 1)
                    inB.release(ObjectFifoPort.Consume, 1)
        for i in range(K):
            make_core(i, writes_out=(i == 0))

        @runtime_sequence(t_ty, t_ty, t_ty)
        def seq(A, B, C):
            ta = shim_dma_single_bd_task(inA, A, sizes=[1,1,1,N], issue_token=True)
            tb = shim_dma_single_bd_task(inB, B, sizes=[1,1,1,N], issue_token=True)
            tc = shim_dma_single_bd_task(outC, C, sizes=[1,1,1,N], issue_token=True)
            dma_start_task(ta, tb, tc); dma_await_task(ta, tb, tc)

with mlir_mod_ctx() as ctx:
    build(AIEDevice.npu2); print(ctx.module)
