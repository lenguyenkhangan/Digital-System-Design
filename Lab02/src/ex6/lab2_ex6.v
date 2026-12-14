// ============================================================================
//  DSD Lab 2 - Experiment 6 : mixed-language design
//  Verilog top level + VHDL counters (bcd_counter_vhd).  Quartus compiles both
//  languages in one project: add bcd_counter_vhd.vhd to the project files.
//  Function = Experiment 4 stopwatch, now counting MM:SS with VHDL counters.
// ============================================================================

// ---------------------------------------------------------------------------
// tick_gen : same as Experiment 4 (needed here because ex6 is a separate project)
// ---------------------------------------------------------------------------
module tick_gen #(parameter N = 50000000)
  (input clk, input rst_n, output reg tick);
  reg [25:0] cnt;                       // 2^26 > 50 000 000

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt  <= 0;
      tick <= 1'b0;
    end
    else if (cnt == N-1) begin
      cnt  <= 0;
      tick <= 1'b1;
    end
    else begin
      cnt  <= cnt + 1'b1;
      tick <= 1'b0;
    end
  end
endmodule

// ---------------------------------------------------------------------------
// hex7seg : same decoder as Experiment 1
// ---------------------------------------------------------------------------
module hex7seg (input [3:0] hex, output reg [6:0] seg);
  always @(*) begin
    case (hex)                  //  gfedcba
      4'h0: seg = 7'b1000000;
      4'h1: seg = 7'b1111001;
      4'h2: seg = 7'b0100100;
      4'h3: seg = 7'b0110000;
      4'h4: seg = 7'b0011001;
      4'h5: seg = 7'b0010010;
      4'h6: seg = 7'b0000010;
      4'h7: seg = 7'b1111000;
      4'h8: seg = 7'b0000000;
      4'h9: seg = 7'b0010000;
      4'hA: seg = 7'b0001000;
      4'hB: seg = 7'b0000011;
      4'hC: seg = 7'b1000110;
      4'hD: seg = 7'b0100001;
      4'hE: seg = 7'b0000110;
      4'hF: seg = 7'b0001110;
      default: seg = 7'b1111111;
    endcase
  end
endmodule

// ---------------------------------------------------------------------------
// Top level: MM:SS stopwatch with VHDL counters
//   SW[0]  = run / stop     KEY[0] = clear     KEY[3] = reset
//   SW[17] = fast mode (x100)
//   HEX3 HEX2 = minutes, HEX1 HEX0 = seconds, HEX7..HEX4 = student ID
// ---------------------------------------------------------------------------
module lab2_ex6 #(parameter CLK_HZ = 50000000,
                  parameter [15:0] STUDENT_ID = 16'h3017)
  (input CLOCK_50, input [3:0] KEY, input [17:0] SW,
   output [17:0] LEDR, output [8:0] LEDG,
   output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire clk = CLOCK_50, rst_n = KEY[3], clr = ~KEY[0], run = SW[0];
  wire tick_1hz, tick_100hz, tick;
  wire [3:0] s0, s1, m0, m1;
  wire c0, c1, c2, c3;
  reg  blink;

  tick_gen #(.N(CLK_HZ))       t1 (.clk(clk), .rst_n(rst_n), .tick(tick_1hz));
  tick_gen #(.N(CLK_HZ / 100)) t2 (.clk(clk), .rst_n(rst_n), .tick(tick_100hz));
  assign tick = SW[17] ? tick_100hz : tick_1hz;

  // A VHDL entity is instantiated exactly like a Verilog module;
  // the VHDL generic MAX is set with #( ).
  // Cascade: en of each stage = co of the previous stage
  bcd_counter_vhd #(.MAX(9)) u_s0 (.clk(clk), .rst_n(rst_n), .clr(clr), .en(tick & run), .q(s0), .co(c0));
  bcd_counter_vhd #(.MAX(5)) u_s1 (.clk(clk), .rst_n(rst_n), .clr(clr), .en(c0),         .q(s1), .co(c1));
  bcd_counter_vhd #(.MAX(9)) u_m0 (.clk(clk), .rst_n(rst_n), .clr(clr), .en(c1),         .q(m0), .co(c2));
  bcd_counter_vhd #(.MAX(5)) u_m1 (.clk(clk), .rst_n(rst_n), .clr(clr), .en(c2),         .q(m1), .co(c3));

  always @(posedge clk or negedge rst_n)        // LEDG0 toggles once per counted second
    if (!rst_n)          blink <= 1'b0;
    else if (tick & run) blink <= ~blink;

  assign LEDR = {17'b0, run};
  assign LEDG = {8'b0, blink};
  hex7seg h0 (.hex(s0), .seg(HEX0));
  hex7seg h1 (.hex(s1), .seg(HEX1));
  hex7seg h2 (.hex(m0), .seg(HEX2));
  hex7seg h3 (.hex(m1), .seg(HEX3));
  hex7seg h4 (.hex(STUDENT_ID[3:0]),   .seg(HEX4));
  hex7seg h5 (.hex(STUDENT_ID[7:4]),   .seg(HEX5));
  hex7seg h6 (.hex(STUDENT_ID[11:8]),  .seg(HEX6));
  hex7seg h7 (.hex(STUDENT_ID[15:12]), .seg(HEX7));
endmodule
