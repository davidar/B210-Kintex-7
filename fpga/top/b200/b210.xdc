set_property -dict {PACKAGE_PIN G11 IOSTANDARD LVCMOS33} [get_ports PPS_IN_EXT]
set_property -dict {PACKAGE_PIN B15 IOSTANDARD LVCMOS33} [get_ports PPS_IN_INT]

set_property -dict {PACKAGE_PIN AA17 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports codec_main_clk_p]
set_property -dict {PACKAGE_PIN AA18 IOSTANDARD LVDS} [get_ports codec_main_clk_n]

set_property -dict {PACKAGE_PIN A8 IOSTANDARD LVCMOS33} [get_ports pll_ce]
set_property -dict {PACKAGE_PIN C9 IOSTANDARD LVCMOS33} [get_ports pll_mosi]
set_property -dict {PACKAGE_PIN A9 IOSTANDARD LVCMOS33} [get_ports pll_sclk]
set_property -dict {PACKAGE_PIN D9 IOSTANDARD LVCMOS33} [get_ports ref_sel]
set_property -dict {PACKAGE_PIN D8 IOSTANDARD LVCMOS33} [get_ports pll_lock]

# set_property -dict {PACKAGE_PIN A14 IOSTANDARD LVCMOS33} [get_ports gps_rxd]
# set_property -dict {PACKAGE_PIN B14 IOSTANDARD LVCMOS33} [get_ports gps_txd]

# #### FX3 Lines ##############################################################
# GPIF Data lines
set_property -dict {PACKAGE_PIN U6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[0]}]
set_property -dict {PACKAGE_PIN AA3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[1]}]
set_property -dict {PACKAGE_PIN V6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[2]}]
set_property -dict {PACKAGE_PIN U5 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[3]}]
set_property -dict {PACKAGE_PIN V3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[4]}]
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[5]}]
set_property -dict {PACKAGE_PIN V4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[6]}]
set_property -dict {PACKAGE_PIN W4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[7]}]
set_property -dict {PACKAGE_PIN W6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[8]}]
set_property -dict {PACKAGE_PIN W1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[9]}]
set_property -dict {PACKAGE_PIN Y6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[10]}]
set_property -dict {PACKAGE_PIN AB2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[11]}]
set_property -dict {PACKAGE_PIN AA5 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[12]}]
set_property -dict {PACKAGE_PIN Y3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[13]}]
set_property -dict {PACKAGE_PIN AC1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[14]}]
set_property -dict {PACKAGE_PIN AA2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[15]}]
set_property -dict {PACKAGE_PIN AE6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[16]}]
set_property -dict {PACKAGE_PIN AD5 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[17]}]
set_property -dict {PACKAGE_PIN AD6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[18]}]
set_property -dict {PACKAGE_PIN AC6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[19]}]
set_property -dict {PACKAGE_PIN AE5 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[20]}]
set_property -dict {PACKAGE_PIN AF3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[21]}]
set_property -dict {PACKAGE_PIN AE3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[22]}]
set_property -dict {PACKAGE_PIN AF2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[23]}]
set_property -dict {PACKAGE_PIN W3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[24]}]
set_property -dict {PACKAGE_PIN AF4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[25]}]
set_property -dict {PACKAGE_PIN AD4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[26]}]
set_property -dict {PACKAGE_PIN AF5 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[27]}]
set_property -dict {PACKAGE_PIN Y1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[28]}]
set_property -dict {PACKAGE_PIN U7 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[29]}]
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[30]}]
set_property -dict {PACKAGE_PIN V1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {GPIF_D[31]}]

set_property -dict {PACKAGE_PIN AD1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports IFCLK]
set_property -dict {PACKAGE_PIN AB5 IOSTANDARD LVCMOS18} [get_ports FX3_EXTINT]

# FX3 CTRL
set_property -dict {PACKAGE_PIN AA4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL0]
set_property -dict {PACKAGE_PIN AE2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL1]
set_property -dict {PACKAGE_PIN AE1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL2]
set_property -dict {PACKAGE_PIN AC2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL3]
set_property -dict {PACKAGE_PIN AB6 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL4]
set_property -dict {PACKAGE_PIN Y2 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL5]
set_property -dict {PACKAGE_PIN AD3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL6]
set_property -dict {PACKAGE_PIN Y5 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL7]
set_property -dict {PACKAGE_PIN AC3 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL8]
set_property -dict {PACKAGE_PIN AB1 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL9]
set_property -dict {PACKAGE_PIN AC4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL11]
set_property -dict {PACKAGE_PIN AB4 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports GPIF_CTL12]

#debug uart
set_property -dict {PACKAGE_PIN AD11 IOSTANDARD LVCMOS18} [get_ports FPGA_RXD0]
set_property -dict {PACKAGE_PIN AE11 IOSTANDARD LVCMOS18} [get_ports FPGA_TXD0]
#GPIO

set_property -dict {PACKAGE_PIN AA13 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[0]}]
set_property -dict {PACKAGE_PIN AC13 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[1]}]
set_property -dict {PACKAGE_PIN AB12 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[2]}]
set_property -dict {PACKAGE_PIN AD13 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[3]}]
set_property -dict {PACKAGE_PIN AE12 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[4]}]
set_property -dict {PACKAGE_PIN AC12 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[5]}]
set_property -dict {PACKAGE_PIN AA12 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[6]}]
set_property -dict {PACKAGE_PIN AF12 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {fp_gpio[7]}]

# LED
set_property -dict {PACKAGE_PIN C11 IOSTANDARD LVCMOS33} [get_ports LED_TXRX1_RX]
set_property -dict {PACKAGE_PIN E12 IOSTANDARD LVCMOS33} [get_ports LED_TXRX1_TX]
set_property -dict {PACKAGE_PIN E13 IOSTANDARD LVCMOS33} [get_ports LED_RX1]
set_property -dict {PACKAGE_PIN D10 IOSTANDARD LVCMOS33} [get_ports LED_RX2]
set_property -dict {PACKAGE_PIN H13 IOSTANDARD LVCMOS33} [get_ports LED_TXRX2_RX]
set_property -dict {PACKAGE_PIN J13 IOSTANDARD LVCMOS33} [get_ports LED_TXRX2_TX]

set_property -dict {PACKAGE_PIN B11 IOSTANDARD LVCMOS33} [get_ports LED_STATUS]
set_property -dict {PACKAGE_PIN F9 IOSTANDARD LVCMOS33} [get_ports LED_CLK_G]
set_property -dict {PACKAGE_PIN F8 IOSTANDARD LVCMOS33} [get_ports LED_CLK_R]

# CAT
set_property -dict {PACKAGE_PIN F23 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports codec_reset]
set_property -dict {PACKAGE_PIN E23 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports codec_en_agc]
set_property -dict {PACKAGE_PIN E22 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports codec_enable]
set_property -dict {PACKAGE_PIN G24 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports codec_txrx]
set_property -dict {PACKAGE_PIN E21 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports codec_sync]
set_property -dict {PACKAGE_PIN F22 IOSTANDARD LVCMOS18 SLEW SLOW PULLTYPE PULLUP } [get_ports cat_ce]
set_property -dict {PACKAGE_PIN A20 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports cat_sclk]
set_property -dict {PACKAGE_PIN B20 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports cat_mosi]
set_property -dict {PACKAGE_PIN G22 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports cat_miso]
set_property -dict {PACKAGE_PIN F24 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports cat_clkout_fpga]

# Control Lines
set_property -dict {PACKAGE_PIN C22 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[0]}]
set_property -dict {PACKAGE_PIN C26 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[1]}]
set_property -dict {PACKAGE_PIN C24 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[2]}]
set_property -dict {PACKAGE_PIN D21 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[3]}]
set_property -dict {PACKAGE_PIN C23 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[4]}]
set_property -dict {PACKAGE_PIN D24 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[5]}]
set_property -dict {PACKAGE_PIN D26 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[6]}]
set_property -dict {PACKAGE_PIN D23 IOSTANDARD LVCMOS18} [get_ports {codec_ctrl_out[7]}]

set_property -dict {PACKAGE_PIN A24 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {codec_ctrl_in[0]}]
set_property -dict {PACKAGE_PIN B21 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {codec_ctrl_in[1]}]
set_property -dict {PACKAGE_PIN C21 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {codec_ctrl_in[2]}]
set_property -dict {PACKAGE_PIN A23 IOSTANDARD LVCMOS18 SLEW SLOW} [get_ports {codec_ctrl_in[3]}]

# Tx Bus P0

# RX Bus P1

# Frame syncs

## RF Hardware Control
set_property -dict {PACKAGE_PIN A15 IOSTANDARD LVCMOS33} [get_ports SFDX1_RX]
set_property -dict {PACKAGE_PIN B12 IOSTANDARD LVCMOS33} [get_ports SFDX1_TX]
set_property -dict {PACKAGE_PIN B10 IOSTANDARD LVCMOS33} [get_ports SFDX2_RX]
set_property -dict {PACKAGE_PIN H11 IOSTANDARD LVCMOS33} [get_ports SFDX2_TX]
set_property -dict {PACKAGE_PIN A13 IOSTANDARD LVCMOS33} [get_ports SRX1_RX]
set_property -dict {PACKAGE_PIN C12 IOSTANDARD LVCMOS33} [get_ports SRX1_TX]
set_property -dict {PACKAGE_PIN A10 IOSTANDARD LVCMOS33} [get_ports SRX2_RX]
set_property -dict {PACKAGE_PIN G10 IOSTANDARD LVCMOS33} [get_ports SRX2_TX]
set_property -dict {PACKAGE_PIN H14 IOSTANDARD LVCMOS33} [get_ports tx_bandsel_a]
set_property -dict {PACKAGE_PIN G12 IOSTANDARD LVCMOS33} [get_ports tx_bandsel_b]
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports rx_bandsel_a]
set_property -dict {PACKAGE_PIN F12 IOSTANDARD LVCMOS33} [get_ports rx_bandsel_b]
set_property -dict {PACKAGE_PIN F13 IOSTANDARD LVCMOS33} [get_ports rx_bandsel_c]

set_property -dict {PACKAGE_PIN D13 IOSTANDARD LVCMOS33} [get_ports tx_enable1]
set_property -dict {PACKAGE_PIN J10 IOSTANDARD LVCMOS33} [get_ports tx_enable2]


# IFCLK is 100 MHz GPIF clock
create_clock -period 10.000 -name IFCLK [get_ports IFCLK]

# AD9361 LVDS data port (bank 32, 1.8 V). Net names per the schematic: RF_RX_D*, RF_TX_D*, RF_*_CLK, RF_*_FRAME.
set_property -dict {PACKAGE_PIN Y17 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_p[0]}]
set_property -dict {PACKAGE_PIN Y18 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_n[0]}]
set_property -dict {PACKAGE_PIN V16 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_p[1]}]
set_property -dict {PACKAGE_PIN V17 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_n[1]}]
set_property -dict {PACKAGE_PIN AA14 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_p[2]}]
set_property -dict {PACKAGE_PIN AA15 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_n[2]}]
set_property -dict {PACKAGE_PIN W18 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_p[3]}]
set_property -dict {PACKAGE_PIN W19 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_n[3]}]
set_property -dict {PACKAGE_PIN Y15 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_p[4]}]
set_property -dict {PACKAGE_PIN Y16 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_n[4]}]
set_property -dict {PACKAGE_PIN AB19 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_p[5]}]
set_property -dict {PACKAGE_PIN AB20 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_d_n[5]}]
set_property -dict {PACKAGE_PIN AF19 IOSTANDARD LVDS} [get_ports {tx_d_p[0]}]
set_property -dict {PACKAGE_PIN AF20 IOSTANDARD LVDS} [get_ports {tx_d_n[0]}]
set_property -dict {PACKAGE_PIN AD20 IOSTANDARD LVDS} [get_ports {tx_d_p[1]}]
set_property -dict {PACKAGE_PIN AE20 IOSTANDARD LVDS} [get_ports {tx_d_n[1]}]
set_property -dict {PACKAGE_PIN AD16 IOSTANDARD LVDS} [get_ports {tx_d_p[2]}]
set_property -dict {PACKAGE_PIN AE16 IOSTANDARD LVDS} [get_ports {tx_d_n[2]}]
set_property -dict {PACKAGE_PIN AB14 IOSTANDARD LVDS} [get_ports {tx_d_p[3]}]
set_property -dict {PACKAGE_PIN AB15 IOSTANDARD LVDS} [get_ports {tx_d_n[3]}]
set_property -dict {PACKAGE_PIN AC14 IOSTANDARD LVDS} [get_ports {tx_d_p[4]}]
set_property -dict {PACKAGE_PIN AD14 IOSTANDARD LVDS} [get_ports {tx_d_n[4]}]
set_property -dict {PACKAGE_PIN AC19 IOSTANDARD LVDS} [get_ports {tx_d_p[5]}]
set_property -dict {PACKAGE_PIN AD19 IOSTANDARD LVDS} [get_ports {tx_d_n[5]}]
set_property -dict {PACKAGE_PIN AB16 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {codec_data_clk_p}]
set_property -dict {PACKAGE_PIN AC16 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {codec_data_clk_n}]
set_property -dict {PACKAGE_PIN AA19 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_frame_p}]
set_property -dict {PACKAGE_PIN AA20 IOSTANDARD LVDS DIFF_TERM TRUE} [get_ports {rx_frame_n}]
set_property -dict {PACKAGE_PIN AC18 IOSTANDARD LVDS} [get_ports {codec_fb_clk_p}]
set_property -dict {PACKAGE_PIN AD18 IOSTANDARD LVDS} [get_ports {codec_fb_clk_n}]
set_property -dict {PACKAGE_PIN AB17 IOSTANDARD LVDS} [get_ports {tx_frame_p}]
set_property -dict {PACKAGE_PIN AC17 IOSTANDARD LVDS} [get_ports {tx_frame_n}]

# AD9361 data clock: 245.76 MHz for two channels at 61.44 MS/s (2R2T timing), the fastest rate the port runs at;
# slower data clocks (240 MHz for 60 MS/s, for example) are covered by the same constraint.
set rx_clk_period 4.069
create_clock -name rx_clk -period $rx_clk_period [get_ports codec_data_clk_p]
create_generated_clock -name radio_clk_1x -divide_by 4 -add -master_clock rx_clk -source [get_pins b200_io_i0/cat_io_lvds_dual_mode_i0/cat_io_lvds_i0/cat_input_lvds_i0/sdr_clk_2x_bufr/O] [get_pins b200_io_i0/cat_io_lvds_dual_mode_i0/BUFGCTRL_radio_clk/O]
create_generated_clock -name radio_clk_2x -divide_by 2 -add -master_clock rx_clk -source [get_pins b200_io_i0/cat_io_lvds_dual_mode_i0/cat_io_lvds_i0/cat_input_lvds_i0/sdr_clk_bufr/O] [get_pins b200_io_i0/cat_io_lvds_dual_mode_i0/BUFGCTRL_radio_clk/O]
# radio_clk is one or the other (BUFGCTRL, selected by misc_outs mimo); clocks derived from them (MMCMs) likewise.
set_clock_groups -physically_exclusive -group [get_clocks -include_generated_clocks radio_clk_1x] -group [get_clocks -include_generated_clocks radio_clk_2x]
set_clock_groups -asynchronous -group [get_clocks -include_generated_clocks rx_clk] -group [get_clocks -include_generated_clocks codec_main_clk_p] -group [get_clocks -include_generated_clocks IFCLK]
# The BUFR clocks inside cat_input_lvds (Vivado derives radio_clk_1x_1 and radio_clk_2x_1 on sdr_clk_bufr and
# sdr_clk_2x_bufr) meet the global radio_clk only at designed crossings: the gray pointers and reset synchronisers
# of the two fifo_short_2clk, synchronizer_false_path stage 0 and the rst_sdr_sync presets (checked endpoint by
# endpoint on a routed build of this port). Same source, so Vivado times them as synchronous and fails on placement
# luck (-0.47 ns setup, -1.44 ns hold on that build). Datapath-only bound below the 8.138 ns period keeps the gray skew safe.
set lvds_bufr_clks [get_clocks -of_objects [get_pins {b200_io_i0/cat_io_lvds_dual_mode_i0/cat_io_lvds_i0/cat_input_lvds_i0/sdr_clk_bufr/O b200_io_i0/cat_io_lvds_dual_mode_i0/cat_io_lvds_i0/cat_input_lvds_i0/sdr_clk_2x_bufr/O}]]
set lvds_glob_clks [get_clocks {radio_clk_1x radio_clk_2x}]
set_max_delay -datapath_only -from $lvds_bufr_clks -to $lvds_glob_clks 8.0
set_max_delay -datapath_only -from $lvds_glob_clks -to $lvds_bufr_clks 8.0

# Source-synchronous DDR timing, after the Ettus E320 constraints. AD9361 figures from its data sheet;
# the PCB skew between clock and data is an assumption (+/-0.1 ns), not measured for this board.
set tDDRX(min) 0.25
set tDDRX(max) 1.25
set tSTX(min) 1.0
set tHTX(min) 0.0
set tCP2X(min) [expr 0.45 * $rx_clk_period]
set tTrns(max) 0.220
set tPCB_RX(max) 0.100
set tPCB_RX(min) -0.100
set tSetupIn [expr $tCP2X(min) - $tDDRX(max) + $tPCB_RX(min)]
set tHoldIn  [expr $tDDRX(min) - $tTrns(max) - $tPCB_RX(max)]
set_input_delay -clock [get_clocks rx_clk] -max [expr $tCP2X(min) - $tSetupIn] [get_ports {rx_d_*[*] rx_frame_*}]
set_input_delay -clock [get_clocks rx_clk] -min $tHoldIn [get_ports {rx_d_*[*] rx_frame_*}]
set_input_delay -clock [get_clocks rx_clk] -max [expr $tCP2X(min) - $tSetupIn] [get_ports {rx_d_*[*] rx_frame_*}] -clock_fall -add_delay
set_input_delay -clock [get_clocks rx_clk] -min $tHoldIn [get_ports {rx_d_*[*] rx_frame_*}] -clock_fall -add_delay
set tPCB_TX(max) 0.100
set tPCB_TX(min) -0.100
set tSetupOut [expr $tSTX(min) - $tPCB_TX(min)]
set tHoldOut [expr $tHTX(min) + $tPCB_TX(max)]
create_generated_clock -name tx_clk -multiply_by 1 -source [get_pins b200_io_i0/cat_io_lvds_dual_mode_i0/cat_io_lvds_i0/cat_output_lvds_i0/ddr_clk_oserdese2/CLK] [get_ports codec_fb_clk_p]
set_output_delay -clock [get_clocks tx_clk] -max $tSetupOut [get_ports {tx_d_*[*] tx_frame_*}]
set_output_delay -clock [get_clocks tx_clk] -max $tSetupOut [get_ports {tx_d_*[*] tx_frame_*}] -clock_fall -add_delay
set_output_delay -clock [get_clocks tx_clk] -min [expr -$tHoldOut] [get_ports {tx_d_*[*] tx_frame_*}]
set_output_delay -clock [get_clocks tx_clk] -min [expr -$tHoldOut] [get_ports {tx_d_*[*] tx_frame_*}] -clock_fall -add_delay
# The output enable (misc_outs[9]) and the delay taps (misc_outs[25:10], loaded through the delay elements' control
# ports on the bus clock) are static controls set by the host while the TX port is idle. tx_clk is created after the
# asynchronous clock groups above, so the bus clock -> tx_clk paths need saying separately.
set_false_path -from [get_cells {misc_outs_r_reg[9]*}] -to [get_ports {tx_d_*[*] tx_frame_* codec_fb_clk_*}]
set_false_path -from [get_clocks -of_objects [get_pins gen_clks/inst/mmcm_adv_inst/CLKOUT1]] -to [get_clocks tx_clk]




set_property IOB TRUE [get_ports {GPIF_D[*]}]
set_property IOB TRUE [get_ports GPIF_CTL0]
set_property IOB TRUE [get_ports GPIF_CTL1]
set_property IOB TRUE [get_ports GPIF_CTL2]
set_property IOB TRUE [get_ports GPIF_CTL3]
set_property IOB TRUE [get_ports GPIF_CTL4]
set_property IOB TRUE [get_ports GPIF_CTL5]
set_property IOB TRUE [get_ports GPIF_CTL7]
set_property IOB TRUE [get_ports GPIF_CTL11]
set_property IOB TRUE [get_ports GPIF_CTL12]



set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
