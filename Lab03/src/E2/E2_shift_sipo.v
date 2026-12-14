// E2 - 4-bit serial-in parallel-out shift register (book Section 17.8): q <= {q[2:0], sin}, sout = q[3]
`timescale 1ns/1ps
//      uses dff_gl (D4)
module sipo4_gl (input sin, clk, clrn, output [3:0] q, output sout);
  wire [3:0] qn;
  dff_gl ff0 (.d(sin),  .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
  dff_gl ff1 (.d(q[0]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff2 (.d(q[1]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(q[2]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
  buf    g_sout (sout, q[3]);
endmodule
