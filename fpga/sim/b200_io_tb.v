`timescale 1ns/1ps
// Testbench for b200_io: two-channel pairing, channel order, radio clock rate, one-channel mode.
module b200_io_tb;
  reg areset = 1, mimo = 0, rx_clk = 0, frame_run = 1;
  reg rx_frame = 0; reg [11:0] rx_data = 0;
  wire radio_clk, radio_rst, rx_stb, tx_stb, tx_clk, tx_frame;
  wire [11:0] rx_i0, rx_q0, rx_i1, rx_q1, tx_data;
  reg [11:0] tx_i0 = 0, tx_q0 = 0, tx_i1 = 0, tx_q1 = 0;
  b200_io dut (.areset(areset), .mimo(mimo), .radio_clk(radio_clk), .radio_rst(radio_rst),
    .rx_i0(rx_i0), .rx_q0(rx_q0), .rx_i1(rx_i1), .rx_q1(rx_q1), .rx_stb(rx_stb),
    .tx_i0(tx_i0), .tx_q0(tx_q0), .tx_i1(tx_i1), .tx_q1(tx_q1), .tx_stb(tx_stb),
    .rx_clk(rx_clk), .rx_frame(rx_frame), .rx_data(rx_data),
    .tx_clk(tx_clk), .tx_frame(tx_frame), .tx_data(tx_data));

  always #8 rx_clk = ~rx_clk;
  integer errors = 0, checks = 0;

  // AD9361 model. Each clock carries one sample: I during the low half, Q at the rising edge.
  // Two-channel: frame high = channel 1 (value 2n+1), frame low = channel 2 (value 2n). One-channel: value n.
  integer cyc = 0; reg [11:0] val = 0;
  always @(posedge rx_clk) begin
    cyc = cyc + 1;
    if (mimo) val = (cyc[0] == 0) ? {cyc[11:1], 1'b1} : {cyc[11:1], 1'b0}; else val = cyc[11:0];
    #2 rx_data = val;                         // I, sampled at the falling edge
  end
  always @(negedge rx_clk) begin
    #2 rx_data = ~val;                        // Q and frame, sampled at the next rising edge
    rx_frame = mimo ? (frame_run ? (cyc[0] == 0) : 1'b1) : 1'b1;
  end

  // radio side
  integer rclk = 0; time last_r = 0; time rper = 0;
  reg [11:0] last_i0 = 0; reg check_rx = 0; reg expect_mimo = 0;
  integer m = 0;
  always @(posedge radio_clk) begin
    rper = $time - last_r; last_r = $time; rclk = rclk + 1;
    m = m + 1; tx_i0 <= {m[10:0], 1'b0}; tx_q0 <= ~{m[10:0], 1'b0}; tx_i1 <= {m[10:0], 1'b1}; tx_q1 <= ~{m[10:0], 1'b1};
    if (check_rx) begin
      checks = checks + 1;
      if (expect_mimo) begin
        if (rper != 32) begin errors = errors + 1; $display("%t radio period %0d, want 32", $time, rper); end
        if (rx_i0[0] !== 1'b0 || rx_i1[0] !== 1'b1 || rx_i0[11:1] !== rx_i1[11:1] || rx_q0 !== ~rx_i0 || rx_q1 !== ~rx_i1) begin
          errors = errors + 1; $display("%t bad pair i0=%h q0=%h i1=%h q1=%h", $time, rx_i0, rx_q0, rx_i1, rx_q1); end
        if (rx_i0[11:1] !== last_i0[11:1] + 11'd1) begin errors = errors + 1; $display("%t skipped: i0=%h after %h", $time, rx_i0, last_i0); end
      end else begin
        if (rper != 16) begin errors = errors + 1; $display("%t radio period %0d, want 16", $time, rper); end
        if (rx_q0 !== ~rx_i0 || rx_i0 !== last_i0 + 12'd1) begin errors = errors + 1; $display("%t bad sample i0=%h q0=%h after %h", $time, rx_i0, rx_q0, last_i0); end
      end
    end
    last_i0 = rx_i0;
  end

  // AD9361 TX side: rising half I, falling half Q; frame high = channel 1.
  reg [11:0] t_i, t_i_prev; reg t_f, t_f_prev, check_tx = 0;
  always @(posedge tx_clk) begin t_i_prev = t_i; t_f_prev = t_f; #1 t_i = tx_data; t_f = tx_frame; end
  always @(negedge tx_clk) begin
    #1 if (check_tx) begin
      checks = checks + 1;
      if (tx_data !== ~t_i) begin errors = errors + 1; $display("%t tx q=%h i=%h", $time, tx_data, t_i); end
      if (expect_mimo) begin
        if (t_f !== t_i[0]) begin errors = errors + 1; $display("%t tx frame=%b with value %h", $time, t_f, t_i); end
        if (t_f === 1'b0 && t_f_prev === 1'b1 && t_i[11:1] !== t_i_prev[11:1]) begin errors = errors + 1; $display("%t tx pair split %h %h", $time, t_i_prev, t_i); end
      end else if (t_i[0] !== 1'b0 && t_i !== 12'd0) begin errors = errors + 1; $display("%t one-channel tx sent radio 1 value %h", $time, t_i); end
    end
  end

  initial begin
    #200 areset = 0;
    #400 expect_mimo = 0; check_rx = 1; check_tx = 1;                 // one channel
    #4000 check_rx = 0; check_tx = 0; $display("one-channel: %0d checks, %0d errors", checks, errors);
    mimo = 1; #800 expect_mimo = 1; check_rx = 1; check_tx = 1;       // two channels
    #8000 check_rx = 0; check_tx = 0; $display("two-channel: %0d checks, %0d errors so far", checks, errors);
    frame_run = 0; rclk = 0; #3200;                                   // frame stuck: the radio clock must keep running
    if (rclk < 90 || rclk > 110) begin errors = errors + 1; $display("frame stuck: %0d radio clocks in 3200 ns, want ~100", rclk); end
    frame_run = 1; #800 check_rx = 1; check_tx = 1; #4000 check_rx = 0; check_tx = 0;   // re-phase after frame returns
    mimo = 0; #800 expect_mimo = 0; check_rx = 1; check_tx = 1; #2000;
    $display("RESULT: %0d checks, %0d errors", checks, errors);
    $finish;
  end
endmodule
