<p><a href="https://www.opensourcesdrlab.com"><img src="images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# B210-Kintex-7

Schematic, mechanical files, FPGA source project and FPGA image for the **OpenSourceSDRLab B210 Kintex-7**, a USRP B210-compatible software-defined radio that pairs the Analog Devices AD9361 RF transceiver with a Xilinx Kintex-7 FPGA.

<p align="center">
  <img src="images/B210-Kintex-7-main.jpg" alt="B210 Kintex-7" width="45%">
  <img src="images/B210-Kintex-7-angle-1.jpg" alt="B210 Kintex-7, angled view" width="45%">
</p>

## Product link

<https://opensourcesdrlab.com/products/b210-kintex-7>

## About the board

- RF transceiver: Analog Devices **AD9361**, 2 TX + 2 RX full duplex, 70 MHz to 6 GHz, up to 56 MHz real-time bandwidth
- RF ports: TRX1, RX1, RX2, TRX2 on SMA connectors; frequency-divided RF front end as on the original USRP B210
- FPGA: Xilinx **Kintex-7 XC7K325T** in place of the Spartan-6 of the original B210; FPGA project for **Vivado 2024.1**
- Host interface: **USB 3.0 Type-C** through a Cypress/Infineon CYUSB3014 (FX3) controller
- Timing: external **10 MHz** and **PPS** inputs (MMCX) and an **onboard GPS module** (MMCX antenna input); the GPSDO slot of the original B210 is removed
- Size: 70 × 97 × 11.5 mm
- Software: works with the Ettus Research **UHD** driver and UHD-based applications (GNU Radio, SDRangel, Gqrx and others). The board needs its own FPGA image, `usrp_b210_fpga.bin`, from this repository's Releases; the stock Ettus image does not run on it.

## Quick start

1. Install UHD from Ettus Research (Windows installer, or the `uhd-host` package on Ubuntu) and download its standard images.
2. Replace `usrp_b210_fpga.bin` in the UHD images folder with the file from the [Releases](../../releases) page.
3. Connect the board to a USB 3.0 port and run `uhd_find_devices` and `uhd_usrp_probe`.

The full steps are in the **[Quick Start Guide](docs/Quick-Start-Guide.md)** ([PDF](docs/Quick-Start-Guide.pdf)).

## User manual

The detailed user manual (Windows and Ubuntu setup, SDRangel, URH, GNU Radio, SDR# and Gqrx) is on our blog: <https://blog.opensourcesdrlab.com/archives/kintex-7-usrp-b210-user-manual>

## About this fork

This is a fork of [OpenSourceSDRLab/B210-Kintex-7](https://github.com/OpenSourceSDRLab/B210-Kintex-7) with changes to the FPGA project. It is not affiliated with OpenSourceSDRLab, and the prebuilt image on the upstream Releases page does not contain these changes.

- **Two-channel mode fixed** (`b200_io.v`, `b210.xdc`): the RX and TX channels are no longer swapped (upstream issue #2), and the two channels of a pair are always sampled together. On the upstream image the channels came out one sample apart on 7 of 12 stream starts; with this change they were aligned on 12 of 12. Measured on a board with UHD 4.9.0 at 4 MS/s.
- **AD9361 data port constrained**: input and output delays added. With them, 13 RX data pins report hold violations of up to 0.50 ns. The upstream design has the same paths without constraints. No data errors were seen in testing.
- **Project upgraded to Vivado 2026.1.**
- `fpga/sim/b200_io_tb.v` is a self-checking testbench for the interface module.
- `fpga/open-fifo/`: an open, generated replacement for the two FIFO Generator cores (the only encrypted netlists in the fabric), with a drop-in Verilog file and the two Tcl lines that swap it in. Optional; see its README.

No image is published here: build `fpga/B210_Project_Firmwire.xpr` and pass the result to UHD with the device argument `fpga=<path to b200.bin>`, which loads it without replacing the installed image.

## LVDS data port (branch lvds)

The `lvds` branch switches the FPGA's AD9361 data port from the 12-bit CMOS interface to LVDS: six differential pairs each way plus clock and frame, on bank 32. With LVDS the port carries two channels at 61.44 MS/s on a 245.76 MHz data clock. The `main` branch keeps the CMOS port.

- `b200_io_lvds.v` (new, LGPL v3 or later) wraps the Ettus `cat_io_lvds_dual_mode` module that the USRP E320 uses. It replaces `b200_io` in `b200.v`. The four `cat_*_lvds.v` files come from UHD v4.9.0.1 `fpga/usrp3/lib/io_cap_gen` and keep their Ettus headers.
- `b200.v` drives the port from the `misc_outs` register. Bit 9 enables the TX outputs, bit 10 loads the delays, and `[15:11]`, `[20:16]` and `[25:21]` are the input data, output data and output clock delay taps. The AD9361 is held in reset from image load until the host's first codec reset pulse.
- `b210.xdc` has the LVDS pins with `DIFF_TERM` on the inputs, the data clock and source-synchronous I/O delays.
- The IDELAY/ODELAY tap calibration is done by the host at start-up, not in the fabric. The fabric holds built-in default taps until the host loads values through `misc_outs`.
- The TX outputs stay high-impedance until the host has put the AD9361 in LVDS mode and set bit 9.
- Edits to the Ettus files are marked in each file. "Modified from the Ettus original" marks the TX output enable. "Pin guard" marks a pad readback and a static test level on every lane, for a host drive-and-compare check of the data lanes. This branch ties the test inputs off in `b200.v`.

UHD configures the AD9361 for CMOS and does not drive these controls, so this image needs a host that does. It is not a drop-in replacement for the `main` image.

## Repository layout

| Path | Contents |
|---|---|
| `hardware/B210-Kintex-7_Schematic.pdf` | Board schematic, revision V2.1 (PDF) |
| `hardware/mechanical/` | Board outline (DWG) and 3D model (STEP) |
| `fpga/` | Vivado 2026.1 project (2024.1 upstream) of the FPGA image (`B210_Project_Firmwire.xpr`), based on the Ettus Research USRP B200/B210 FPGA design |
| `examples/gnuradio/` | GNU Radio Companion example flowgraphs |
| `docs/` | Quick Start Guide (Markdown and PDF) |
| `images/` | Product photos |

## Downloads (Releases)

Large and prebuilt files are attached to the [Releases](../../releases) page instead of being stored in the repository:

| File | Contents |
|---|---|
| `B210-Kintex-7_FPGA-image_Vivado2024.1.zip` | `usrp_b210_fpga.bin` for this board (FPGA image V2.0, built 2026-10-22 from `fpga/`) |
| `SHA256SUMS.txt` | SHA-256 checksums of the files above |

Check a download with `shasum -a 256 -c SHA256SUMS.txt` (macOS / Linux) or `certutil -hashfile <file> SHA256` (Windows).

## Licence

Files created by OpenSourceSDRLab are released under the [Apache License 2.0](LICENSE). The FPGA design in `fpga/` is derived from the Ettus Research USRP FPGA code in UHD and remains under the GNU LGPL v3 ([fpga/LICENSE.md](fpga/LICENSE.md)); Xilinx IP configuration files remain under Xilinx/AMD terms. See [NOTICE.md](NOTICE.md) for the file-by-file list.

## Support

- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>
- Blog and user manuals: <https://blog.opensourcesdrlab.com>

---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
