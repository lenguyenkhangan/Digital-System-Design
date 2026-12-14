// E9 - Counter with an arbitrary sequence (book Example 3.21, Table 3.2), q = {y1, y2, y3, y4}, y4 = LSB
`timescale 1ns/1ps
//      0000 0001 0011 0101 0111 1001 1011 1101 1111 0010 0100 0110 1000 1010 1100 1110 0000 ...
//      next-state equations (from the Karnaugh maps):
//      D1 = y1 y2' + y1 y3' + y1' y2 y3          D2 = y2 ^ y3
//      D3 = y1 y3' + y2 y3' + y4 y3' + y1 y2 y4  D4 = y1' y4 + y2' y4 + y3' y4 + y1' y2' y3'
//      uses dff_gl (D4)
module seq_cnt_gl (input clk, clrn, output [3:0] q);
  wire y1 = q[3], y2 = q[2], y3 = q[1], y4 = q[0];
  wire [3:0] qn, d;
  wire y1n = qn[3], y2n = qn[2], y3n = qn[1];
  wire a1, a2, a3, c1, c2, c3, c4, e1, e2, e3, e4;

  // D1 = y1 y2' + y1 y3' + y1' y2 y3
  and #1 g_a1 (a1,   y1,  y2n);
  and #1 g_a2 (a2,   y1,  y3n);
  and #1 g_a3 (a3,   y1n, y2,  y3);
  or  #1 g_d1 (d[3], a1,  a2,  a3);

  // D2 = y2 ^ y3
  xor #1 g_d2 (d[2], y2, y3);

  // D3 = y1 y3' + y2 y3' + y4 y3' + y1 y2 y4
  and #1 g_c1 (c1,   y1, y3n);
  and #1 g_c2 (c2,   y2, y3n);
  and #1 g_c3 (c3,   y4, y3n);
  and #1 g_c4 (c4,   y1, y2, y4);
  or  #1 g_d3 (d[1], c1, c2, c3, c4);

  // D4 = y1' y4 + y2' y4 + y3' y4 + y1' y2' y3'
  and #1 g_e1 (e1,   y1n, y4);
  and #1 g_e2 (e2,   y2n, y4);
  and #1 g_e3 (e3,   y3n, y4);
  and #1 g_e4 (e4,   y1n, y2n, y3n);
  or  #1 g_d4 (d[0], e1,  e2,  e3, e4);

  dff_gl ff1 (.d(d[3]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
  dff_gl ff2 (.d(d[2]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(d[1]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff4 (.d(d[0]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
endmodule
