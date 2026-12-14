// E1 - 4-bit register with load enable and asynchronous clear: q <= load ? din : q
`timescale 1ns/1ps
//      uses mux2_gl (C1) and dff_gl (D4)
module reg4_gl (input [3:0] din, input load, clk, clrn, output [3:0] q);
  wire [3:0] d, qn;
  mux2_gl m0 (.i0(q[0]), .i1(din[0]), .s(load), .y(d[0]));
  mux2_gl m1 (.i0(q[1]), .i1(din[1]), .s(load), .y(d[1]));
  mux2_gl m2 (.i0(q[2]), .i1(din[2]), .s(load), .y(d[2]));
  mux2_gl m3 (.i0(q[3]), .i1(din[3]), .s(load), .y(d[3]));

  dff_gl ff0 (.d(d[0]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
  dff_gl ff1 (.d(d[1]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff2 (.d(d[2]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(d[3]), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
endmodule
