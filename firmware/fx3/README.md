# FX3 firmware patches

Patches against Ettus's B200/B210 FX3 firmware (UHD `firmware/fx3/b200/`, GPL-3.0, tested on UHD v4.9.0.1 with the
Cypress/Infineon FX3 SDK 1.3.5). Only the patches live here; build the firmware from UHD's tree as usual and apply them
first, e.g. `patch -p1 -d uhd/firmware/fx3/b200 < dma-buffers.patch`.

## dma-buffers.patch: 4 data DMA buffers instead of 2

The data endpoints use 2 x 16 KiB DMA buffers. Every packet the FPGA ends with PKTEND commits the current buffer as one
USB transfer, so when a short packet lands between two full ones, both buffers are busy and the FPGA cannot start the
next full packet until the first one has drained: filling and draining take turns instead of overlapping. With 4
buffers they overlap again.

It matters for FPGA designs that interleave short packets (control responses, status words) with full sample packets
at high rates. Measured on this board with such a design: a GPIF bench ceiling of 182 MB/s with 2 buffers and
312 MB/s with 4; on hardware, a raw 60 MS/s sc16 stream went from losing frames to 99.99 % delivered (10 s, 229 MB/s)
with no other change. With UHD's own FPGA image the difference should be small (it seldom sends short packets in a
stream); not measured.

Memory: 2 directions x 4 x 16 KiB + 4 KiB control = 132 KiB of the 208 KiB buffer area that UHD's
`fx3_mem_map.patch` leaves (5 buffers would also fit, 6 does not).
