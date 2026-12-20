# Open replacement for the two FIFO Generator cores

The B200 design's `axi_fifo_2clk.v` instantiates two Xilinx FIFO Generator cores, `fifo_4k_2clk`
(72 bits x 512, block RAM) and `fifo_short_2clk` (72 bits x 32, distributed RAM), both in
independent-clocks first-word-fall-through mode with an asynchronous reset. Every sample and every
control word of the design passes through them. They are delivered as encrypted netlists, so they
are the one part of the fabric that cannot be read.

`fifo2clk.py` generates drop-in modules with the same names and ports from Amaranth's
`AsyncFIFOBuffered` (Gray-code pointers, the write-side reset carried into the read domain through
synchronisers marked `ASYNC_REG`). `fifo_2clk.v` is the generated output, checked in so the swap
needs no Python. With it the design is source-complete apart from the Clocking Wizard.

## Using it in the Vivado project

In the project (or a Tcl script before synthesis):

```tcl
add_files fpga/open-fifo/fifo_2clk.v
foreach ip {fifo_4k_2clk fifo_short_2clk} { remove_files [get_files -quiet *${ip}.xci] }
```

Then rebuild. The two cores are the only `.xci` files the swap touches.

## Status

Built and run on a B210-Kintex-7 board (December 2026) under full-rate two-channel streaming, in
place of the vendor cores, with no change in behaviour; timing met with margin to spare (the
replacement is slightly smaller than the cores it replaces). Simulation: `python -m pytest
test_fifo2clk.py` (needs `amaranth` and `pytest`) checks FWFT behaviour, data-count ports, reset in
both domains and random traffic against a model.

## Regenerating

```sh
pip install amaranth pytest
python fifo2clk.py fifo_2clk.v
```

Licence: MIT, as the rest of this fork's additions.
