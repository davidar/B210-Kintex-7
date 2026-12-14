//
// Copyright 2015 Ettus Research, A National Instruments Company
// SPDX-License-Identifier: LGPL-3.0
//
// Description: AD9361 CMOS interface for the B210-class boards (derived from the E31X IO module).
//
// Clocking: io_clk is the AD9361 data clock on a global buffer. radio_clk is the same clock through a
// gated global buffer: every pulse in one-channel mode, every second pulse in two-channel mode, where the
// data clock runs at twice the sample rate. The gate is phased from rx_frame, so the radio clock edge always
// falls midway between updates of the sample registers and both channels of a pair are taken together.
// Both clocks are one timing clock (codec_data_clk_p); every crossing is an ordinary single-cycle path.
//
// Channel order: the sample with rx_frame/tx_frame high is AD9361 channel 1, which is port B on the B210,
// so it belongs to radio 1 (as in the Ettus B200 b200_io.v).
//

module b200_io (
  input areset,
  input mimo,
  // Baseband sample interface
  output radio_clk,
  output radio_rst,
  output reg [11:0] rx_i0,
  output reg [11:0] rx_q0,
  output reg [11:0] rx_i1,
  output reg [11:0] rx_q1,
  output reg rx_stb,
  input [11:0] tx_i0,
  input [11:0] tx_q0,
  input [11:0] tx_i1,
  input [11:0] tx_q1,
  output reg tx_stb,
  // AD9361 interface
  input rx_clk,
  input rx_frame,
  input [11:0] rx_data,
  output tx_clk,
  output tx_frame,
  output [11:0] tx_data
);

  /****************************************************************************
  ** Clocks and resets
  ****************************************************************************/
  wire io_clk;
  BUFG bufg_io_clk (.I(rx_clk), .O(io_clk));

  reg radio_ce = 1'b1;
  BUFGCE bufgce_radio_clk (.I(rx_clk), .CE(radio_ce), .O(radio_clk));

  synchronizer #(.STAGES(3), .INITIAL_VAL(1'b1)) sychronizer_radio_rst (
    .clk(radio_clk), .rst(areset), .in(1'b0), .out(radio_rst));

  wire io_rst;
  synchronizer #(.STAGES(3), .INITIAL_VAL(1'b1)) sychronizer_io_rst (
    .clk(io_clk), .rst(areset), .in(1'b0), .out(io_rst));

  wire mimo_sync;
  synchronizer synchronizer_mimo (.clk(io_clk), .rst(io_rst), .in(mimo), .out(mimo_sync));

  /****************************************************************************
  ** RX Capture Interface
  ****************************************************************************/
  wire [11:0] rx_i, rx_q;
  genvar n;
  generate
    for (n = 0; n < 12; n = n + 1) begin
      IDDR #(.DDR_CLK_EDGE("SAME_EDGE")) iddr (
        .C(io_clk), .CE(1'b1), .R(1'b0), .S(1'b0),
        .D(rx_data[n]), .Q1(rx_q[n]), .Q2(rx_i[n]));
    end
  endgenerate

  wire rx_frame_rising, rx_frame_falling;
  IDDR #(.DDR_CLK_EDGE("SAME_EDGE")) iddr_frame (
    .C(io_clk), .CE(1'b1), .R(1'b0), .S(1'b0),
    .D(rx_frame), .Q1(rx_frame_rising), .Q2(rx_frame_falling));

  // Two-channel mode: "first" marks the io_clk edge that holds the first half of a pair (rx_frame high).
  // While rx_frame is alternating it sets the phase; otherwise the phase free-runs, so radio_clk never stops.
  reg rx_frame_del = 1'b0;
  wire first = (rx_frame_rising ^ rx_frame_del) ? rx_frame_rising : radio_ce;
  reg [11:0] rx_i_first, rx_q_first;

  always @(posedge io_clk or posedge io_rst) begin
    if (io_rst) begin
      rx_stb       <= 1'b0;
      radio_ce     <= 1'b1;
      rx_frame_del <= 1'b0;
    end else begin
      rx_frame_del <= rx_frame_rising;
      if (mimo_sync) begin
        // radio_clk passes the edge after the second half, i.e. the next "first" edge
        radio_ce <= ~first;
        if (first) begin
          rx_i_first <= rx_i;
          rx_q_first <= rx_q;
        end else begin
          rx_i1 <= rx_i_first;
          rx_q1 <= rx_q_first;
          rx_i0 <= rx_i;
          rx_q0 <= rx_q;
        end
        rx_stb  <= ~first;
      end else begin
        radio_ce <= 1'b1;
        rx_i0   <= rx_i;
        rx_q0   <= rx_q;
        rx_i1   <= rx_i;
        rx_q1   <= rx_q;
        rx_stb  <= 1'b1;
      end
    end
  end

  /****************************************************************************
  ** TX Output Interface
  ****************************************************************************/
  reg [11:0] tx_i, tx_q;
  reg tx_frame_int = 1'b1;
  generate
    for (n = 0; n < 12; n = n + 1) begin
      ODDR #(.DDR_CLK_EDGE("SAME_EDGE")) oddr (
        .C(io_clk), .CE(1'b1), .R(1'b0), .S(1'b0),
        .D1(tx_i[n]), .D2(tx_q[n]), .Q(tx_data[n]));
    end
  endgenerate

  ODDR #(.DDR_CLK_EDGE("SAME_EDGE")) oddr_frame (
    .C(io_clk), .CE(1'b1), .R(1'b0), .S(1'b0),
    // In SISO mode, TX frame is asserted only on the falling edge
    .D1(tx_frame_int), .D2(tx_frame_int & mimo_sync), .Q(tx_frame));

  ODDR #(.DDR_CLK_EDGE("SAME_EDGE")) oddr_clk (
    .C(io_clk), .CE(1'b1), .R(1'b0), .S(1'b0),
    .D1(1'b1), .D2(1'b0), .Q(tx_clk));

  reg [11:0] tx_i_hold, tx_q_hold;
  always @(posedge io_clk or posedge io_rst) begin
    if (io_rst) begin
      tx_stb       <= 1'b0;
      tx_frame_int <= 1'b1;
    end else begin
      if (mimo_sync) begin
        tx_stb <= ~first;
        if (~first) begin
          // The radios changed their outputs one io_clk period ago. Radio 1 goes out with tx_frame high.
          tx_i         <= tx_i1;
          tx_q         <= tx_q1;
          tx_i_hold    <= tx_i0;
          tx_q_hold    <= tx_q0;
          tx_frame_int <= 1'b1;
        end else begin
          tx_i         <= tx_i_hold;
          tx_q         <= tx_q_hold;
          tx_frame_int <= 1'b0;
        end
      end else begin
        tx_stb       <= 1'b1;
        tx_frame_int <= 1'b1;
        if ({tx_i0,tx_q0} != 24'd0) begin
          tx_i <= tx_i0;
          tx_q <= tx_q0;
        end else begin
          tx_i <= tx_i1;
          tx_q <= tx_q1;
        end
      end
    end
  end

endmodule
