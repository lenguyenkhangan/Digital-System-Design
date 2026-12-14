// E11 - 4-bit linear-feedback shift register (polynomial x^4 + x^3 + 1): q <= {q[2:0], q[3] ^ q[2]}
`timescale 1ns/1ps
//       15 states (every value except 0000); reset loads the seed 0001 with the asynchronous preset
//       uses dff_gl (D4)
module lfsr4_gl (input clk, rstn, output [3:0] q);
  wire [3:0] qn;
  wire fb;
  xor #1 g_fb (fb, q[3], q[2]);

  dff_gl ff0 (.d(fb),   .clk(clk), .clrn(1'b1), .prn(rstn), .q(q[0]), .qn(qn[0]));
  dff_gl ff1 (.d(q[0]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff2 (.d(q[1]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(q[2]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
endmodule
