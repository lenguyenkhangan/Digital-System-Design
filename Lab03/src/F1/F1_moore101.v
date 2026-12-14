// F1 - Moore sequence detector for "101" (overlapping), gate level with D flip-flops
`timescale 1ns/1ps
//      S0 = 00 (start), S1 = 01 (saw 1), S2 = 10 (saw 10), S3 = 11 (saw 101, z = 1)
//      D1 = q0 x' + q1 q0' x      D0 = x      z = q1 q0       uses dff_gl (D4)
module moore101_gl (input x, clk, clrn, output z, output [1:0] q);
  wire xn, t1, t2, d1;
  wire [1:0] qn;

  not #1 g_xn (xn, x);
  and #1 g_t1 (t1, q[0], xn);
  and #1 g_t2 (t2, q[1], qn[0], x);
  or  #1 g_d1 (d1, t1,   t2);
  and #1 g_z  (z,  q[1], q[0]);

  dff_gl ff1 (.d(d1), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff0 (.d(x),  .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
endmodule
