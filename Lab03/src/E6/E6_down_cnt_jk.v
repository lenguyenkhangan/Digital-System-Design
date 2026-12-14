// E6 - Modulo-8 count-down counter with JK flip-flops (book Section 2.4.1, Equation 2.19)
`timescale 1ns/1ps
//      y1 y2 y3, y3 = low-order bit:  Jy1 = Ky1 = y2'y3',  Jy2 = Ky2 = y3',  Jy3 = Ky3 = 1
//      uses jkff_gl (D5); q = {y1, y2, y3}
module down_cnt8_jk (input clk, clrn, output [2:0] q);
  wire [2:0] qn;
  wire j1;
  and #1 g_j1 (j1, qn[1], qn[0]);
  jkff_gl ff1 (.j(j1),    .k(j1),    .clk(clk), .clrn(clrn), .q(q[2]), .qn(qn[2]));
  jkff_gl ff2 (.j(qn[0]), .k(qn[0]), .clk(clk), .clrn(clrn), .q(q[1]), .qn(qn[1]));
  jkff_gl ff3 (.j(1'b1),  .k(1'b1),  .clk(clk), .clrn(clrn), .q(q[0]), .qn(qn[0]));
endmodule
