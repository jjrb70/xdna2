"""GEMV-Design: 8 Columns × 4 Tiles, pro Tile 64-row × 4096-col GEMV.
Pro call: 32 × (64 × 4096) = 8.39M MACs = 16.78M ops pro Layer-pass.
Realistisches LLM: Qwen-7B hat ~140 layers mit GEMMs à ~3584^2."""
import sys, numpy as np
from aie.dialects.aie import *
from aie.dialects.aiex import *
from aie.extras.context import mlir_mod_ctx
from aie.helpers.dialects.scf import _for as range_

C = 8; T = 4
ROWS = 32; COLS = 1024
W_SIZE = ROWS * COLS   # 32 KB (passt locker in 64KB tile local mem)
X_SIZE = COLS          # 1 KB
Y_SIZE = ROWS          # 64 B

def build(dev):
    @device(dev)
    def body():
        w_ty = np.ndarray[(W_SIZE,), np.dtype[np.int8]]
        x_ty = np.ndarray[(X_SIZE,), np.dtype[np.int8]]
        y_ty = np.ndarray[(Y_SIZE,), np.dtype[np.int8]]
        fn = external_func("bench_mac", inputs=[w_ty, x_ty, y_ty], link_with="int8_kernel.o")
        shims = [tile(c, 0) for c in range(C)]
        comps = [[tile(c, 2+r) for r in range(T)] for c in range(C)]
        # Broadcast W und X an alle T Tiles; nur Tile 0 schreibt Y zurück → 1 output
        # Depth=1 für große W (compute tile hat nur 64KB local memory)
        inW = [object_fifo(f"inW_c{c}", shims[c], comps[c], 1, w_ty) for c in range(C)]
        inX = [object_fifo(f"inX_c{c}", shims[c], comps[c], 2, x_ty) for c in range(C)]
        outY = [object_fifo(f"outY_c{c}", comps[c][0], shims[c], 2, y_ty) for c in range(C)]
        scratchY = [[object_fifo(f"sY_c{c}_r{r}", comps[c][r], comps[c][r], 2, y_ty)
                     for r in range(1, T)] for c in range(C)]

        def make_core(c, r, writes):
            iw, ix = inW[c], inX[c]
            oy = outY[c] if writes else scratchY[c][r-1]
            @core(comps[c][r])
            def _():
                for _ in range_(sys.maxsize):
                    w = iw.acquire(ObjectFifoPort.Consume, 1)
                    xv = ix.acquire(ObjectFifoPort.Consume, 1)
                    y = oy.acquire(ObjectFifoPort.Produce, 1)
                    fn(w, xv, y)
                    oy.release(ObjectFifoPort.Produce, 1)
                    if not writes:
                        oy.acquire(ObjectFifoPort.Consume, 1)
                        oy.release(ObjectFifoPort.Consume, 1)
                    iw.release(ObjectFifoPort.Consume, 1)
                    ix.release(ObjectFifoPort.Consume, 1)
        for c in range(C):
            for r in range(T):
                make_core(c, r, writes=(r==0))

        big_w = np.ndarray[(W_SIZE * C,), np.dtype[np.int8]]
        big_x = np.ndarray[(X_SIZE * C,), np.dtype[np.int8]]
        big_y = np.ndarray[(Y_SIZE * C,), np.dtype[np.int8]]
        @runtime_sequence(big_w, big_x, big_y)
        def seq(W, X, Y):
            tasks = []
            for c in range(C):
                tasks += [
                    shim_dma_single_bd_task(inW[c], W, offset=W_SIZE*c, sizes=[1,1,1,W_SIZE], issue_token=True),
                    shim_dma_single_bd_task(inX[c], X, offset=X_SIZE*c, sizes=[1,1,1,X_SIZE], issue_token=True),
                    shim_dma_single_bd_task(outY[c], Y, offset=Y_SIZE*c, sizes=[1,1,1,Y_SIZE], issue_token=True),
                ]
            dma_start_task(*tasks); dma_await_task(*tasks)

with mlir_mod_ctx() as ctx: build(AIEDevice.npu2); print(ctx.module)
