// ============================================================================
//  DSD Lab 2 - Experiment 3 : Latch versus flip-flop, asynchronous versus
//  synchronous reset, register with load enable
//  KEY[0] is used as a MANUAL clock in this experiment only (one press = one
//  rising edge) so that every clock edge can be seen by eye.
// ============================================================================

// gated D latch: transparent while g = 1  (an inferred latch - on purpose!)
module d_latch (input g, input d, output reg q);
  always @(*) begin
    if (g)
      q = d;                 // no else: q keeps its value when g = 0
  end
endmodule

// D flip-flop with ASYNCHRONOUS active-low reset
module dff_async (input clk, input rst_n, input d, output reg q);
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q <= 1'b0;             // reset immediately, no clock needed
    else
      q <= d;
  end
endmodule

// D flip-flop with SYNCHRONOUS active-low reset
module dff_sync (input clk, input rst_n, input d, output reg q);
  always @(posedge clk) begin
    if (!rst_n)
      q <= 1'b0;             // reset only on a clock edge
    else
      q <= d;
  end
endmodule

// N-bit register with synchronous load enable and asynchronous reset
module reg_en #(parameter N = 8)
  (input clk, input rst_n, input en, input [N-1:0] d, output reg [N-1:0] q);
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q <= {N{1'b0}};
    else if (en)
      q <= d;                // load
                             // en = 0: hold (no else needed in a clocked block)
  end
endmodule

// hex7seg : same decoder as Experiment 1 (needed here because ex3 is a separate project)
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
// Top level
//   SW[0] = d (1-bit elements)   SW[1] = g (latch gate)   SW[2] = en (register)
//   SW[17:10] = register data    KEY[0] = clock (press)   KEY[1] = rst_n
//   LEDR[0] latch q   LEDR[1] dff_async q   LEDR[2] dff_sync q
//   LEDR[17:10] register q, also on HEX1-HEX0      LEDG[8] = clock
// ---------------------------------------------------------------------------
module lab2_ex3 (input CLOCK_50, input [3:0] KEY, input [17:0] SW,
                 output [17:0] LEDR, output [8:0] LEDG,
                 output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire clk   = ~KEY[0];          // pressed -> 1 : rising edge on press
  wire rst_n =  KEY[1];          // pressed -> 0 : reset active
  wire q_lat, q_async, q_sync;
  wire [7:0] q_reg;

  d_latch    u_lat   (.g(SW[1]), .d(SW[0]), .q(q_lat));
  dff_async  u_async (.clk(clk), .rst_n(rst_n), .d(SW[0]), .q(q_async));
  dff_sync   u_sync  (.clk(clk), .rst_n(rst_n), .d(SW[0]), .q(q_sync));
  reg_en #(8) u_reg  (.clk(clk), .rst_n(rst_n), .en(SW[2]), .d(SW[17:10]), .q(q_reg));

  assign LEDR = {q_reg, 7'b0, q_sync, q_async, q_lat};
  assign LEDG = {clk, 7'b0, ~rst_n};
  hex7seg h0 (.hex(q_reg[3:0]), .seg(HEX0));
  hex7seg h1 (.hex(q_reg[7:4]), .seg(HEX1));
  assign HEX2 = 7'h7F, HEX3 = 7'h7F, HEX4 = 7'h7F, HEX5 = 7'h7F, HEX6 = 7'h7F, HEX7 = 7'h7F;
endmodule
