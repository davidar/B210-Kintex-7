//
// SPDX-License-Identifier: LGPL-3.0-or-later
//
// Description: AD9361 LVDS interface for the B210-class Kintex-7 board, built on the Ettus
// cat_io_lvds_dual_mode module (as used in the USRP E320).
//
// radio_clk runs at the sample rate in both modes: data clock / 2 with one channel (1R1T timing),
// data clock / 4 with two channels (2R2T timing). With a 245.76 MHz data clock that is two channels
// at 61.44 MS/s each.
//
// Channel order: the first sample of a frame is AD9361 channel 1, which is port B on the B210 and
// therefore radio 1; AD9361 channel 2 is radio 0 (as in the Ettus B200 b200_io.v).
//

module b200_io_lvds #(
  parameter INPUT_DATA_DELAY  = 27,
  parameter OUTPUT_DATA_DELAY = 19
) (
  input clk100,          // free-running 100 MHz, source of the 200 MHz delay-control reference
  input mimo,
  input tx_out_en,       // 0 = outputs to the AD9361 high-impedance; set once the AD9361 is in LVDS mode
  // Pin guard: test = every TX lane static at test_level; pad readback, asynchronous
  input pins_test,
  input pins_level,
  output [7:0] tx_pad,   // {FB_CLK, TX_FRAME, TX_D[5:0]}
  output [6:0] rx_pad,   // {RX_FRAME, RX_D[5:0]}
  output reg clk_tog = 1'b0,   // toggles on every radio_clk (the AD9361 data clock / 2 or / 4)
  // Run-time delay calibration (ctrl_clk domain). While delay_load is low the built-in defaults stay in force;
  // while it is high, any change of the three tap values is loaded into the delay elements.
  input ctrl_clk,
  input delay_load,
  input [4:0] in_data_delay,
  input [4:0] out_data_delay,
  input [4:0] out_clk_delay,
  // Baseband sample interface
  output radio_clk,
  input  radio_rst,      // synchronous to radio_clk
  output rx_aligned,
  output [11:0] rx_i0,
  output [11:0] rx_q0,
  output [11:0] rx_i1,
  output [11:0] rx_q1,
  input [11:0] tx_i0,
  input [11:0] tx_q0,
  input [11:0] tx_i1,
  input [11:0] tx_q1,
  // AD9361 LVDS interface
  input        rx_clk_p,
  input        rx_clk_n,
  input        rx_frame_p,
  input        rx_frame_n,
  input  [5:0] rx_d_p,
  input  [5:0] rx_d_n,
  inout        tx_clk_p,
  inout        tx_clk_n,
  inout        tx_frame_p,
  inout        tx_frame_n,
  inout  [5:0] tx_d_p,
  inout  [5:0] tx_d_n
);

  always @(posedge radio_clk) clk_tog <= ~clk_tog;

  // 200 MHz reference for IDELAYCTRL
  wire clk200_u, clk200, pll_fb;
  PLLE2_BASE #(
    .CLKIN1_PERIOD(10.0), .CLKFBOUT_MULT(10), .DIVCLK_DIVIDE(1), .CLKOUT0_DIVIDE(5)
  ) pll_clk200 (
    .CLKIN1(clk100), .CLKFBIN(pll_fb), .CLKFBOUT(pll_fb),
    .CLKOUT0(clk200_u), .CLKOUT1(), .CLKOUT2(), .CLKOUT3(), .CLKOUT4(), .CLKOUT5(),
    .LOCKED(), .PWRDWN(1'b0), .RST(1'b0));
  BUFG bufg_clk200 (.I(clk200_u), .O(clk200));

  // One-channel mode: send radio 0 unless only radio 1 is driving samples.
  reg tx_from_radio1 = 1'b0;
  always @(posedge radio_clk)
    tx_from_radio1 <= ({tx_i0, tx_q0} == 24'd0) && ({tx_i1, tx_q1} != 24'd0);

  // Delay taps: while delay_load is high, pulse the load strobe once for every new tap value.
  wire [14:0] taps = {in_data_delay, out_data_delay, out_clk_delay};
  reg  [14:0] taps_loaded = 15'd0;
  reg         taps_valid  = 1'b0;
  reg         ld          = 1'b0;
  always @(posedge ctrl_clk) begin
    ld <= 1'b0;
    if (delay_load && !ld && (!taps_valid || taps_loaded != taps)) begin
      taps_loaded <= taps;
      taps_valid  <= 1'b1;
      ld          <= 1'b1;
    end
  end

  cat_io_lvds_dual_mode #(
    .INVERT_FRAME_RX    (0),
    .INVERT_DATA_RX     (6'b00_0000),
    .INVERT_FRAME_TX    (0),
    .INVERT_DATA_TX     (6'b00_0000),
    .USE_CLOCK_IDELAY   (0),
    .USE_DATA_IDELAY    (1),
    .DATA_IDELAY_MODE   ("VAR_LOAD"),
    .CLOCK_IDELAY_MODE  ("FIXED"),
    .INPUT_CLOCK_DELAY  (0),
    .INPUT_DATA_DELAY   (INPUT_DATA_DELAY),
    .USE_CLOCK_ODELAY   (1),
    .USE_DATA_ODELAY    (1),
    .DATA_ODELAY_MODE   ("VAR_LOAD"),
    .CLOCK_ODELAY_MODE  ("VAR_LOAD"),
    .OUTPUT_CLOCK_DELAY (0),
    .OUTPUT_DATA_DELAY  (OUTPUT_DATA_DELAY)
  ) cat_io_lvds_dual_mode_i0 (
    .clk200 (clk200),
    .tx_out_en (tx_out_en),
    .tx_test (pins_test), .tx_test_level (pins_level), .tx_pad (tx_pad), .rx_pad (rx_pad),
    .a_mimo  (mimo),
    .a_tx_ch (~tx_from_radio1),          // module channel 1 carries radio 0
    .ctrl_clk               (ctrl_clk),
    .ctrl_in_data_delay     (taps_loaded[14:10]),
    .ctrl_in_clk_delay      (5'b00000),
    .ctrl_ld_in_data_delay  (ld),
    .ctrl_ld_in_clk_delay   (1'b0),
    .ctrl_out_data_delay    (taps_loaded[9:5]),
    .ctrl_out_clk_delay     (taps_loaded[4:0]),
    .ctrl_ld_out_data_delay (ld),
    .ctrl_ld_out_clk_delay  (ld),
    .radio_rst    (radio_rst),
    .radio_clk    (radio_clk),
    .rx_aligned   (rx_aligned),
    .rx_i0        (rx_i1),
    .rx_q0        (rx_q1),
    .rx_i1        (rx_i0),
    .rx_q1        (rx_q0),
    .tx_i0        (tx_i1),
    .tx_q0        (tx_q1),
    .tx_i1        (tx_i0),
    .tx_q1        (tx_q0),
    .rx_clk_p   (rx_clk_p),
    .rx_clk_n   (rx_clk_n),
    .rx_frame_p (rx_frame_p),
    .rx_frame_n (rx_frame_n),
    .rx_d_p     (rx_d_p),
    .rx_d_n     (rx_d_n),
    .tx_clk_p   (tx_clk_p),
    .tx_clk_n   (tx_clk_n),
    .tx_frame_p (tx_frame_p),
    .tx_frame_n (tx_frame_n),
    .tx_d_p     (tx_d_p),
    .tx_d_n     (tx_d_n)
  );
endmodule
