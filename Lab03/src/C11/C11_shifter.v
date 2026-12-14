// C11 - 4-bit logical left barrel shifter (book Section 17.5): y = a << sh, sh = 0..3
`timescale 1ns/1ps
//       stage 1 shifts by 1 when sh[0] = 1, stage 2 shifts by 2 when sh[1] = 1; uses mux2_gl (C1)
module shl4_gl (input [3:0] a, input [1:0] sh, output [3:0] y);
  wire [3:0] t;
  // stage 1: shift left by 1
  mux2_gl m1_0 (.i0(a[0]), .i1(1'b0), .s(sh[0]), .y(t[0]));
  mux2_gl m1_1 (.i0(a[1]), .i1(a[0]), .s(sh[0]), .y(t[1]));
  mux2_gl m1_2 (.i0(a[2]), .i1(a[1]), .s(sh[0]), .y(t[2]));
  mux2_gl m1_3 (.i0(a[3]), .i1(a[2]), .s(sh[0]), .y(t[3]));

  // stage 2: shift left by 2
  mux2_gl m2_0 (.i0(t[0]), .i1(1'b0), .s(sh[1]), .y(y[0]));
  mux2_gl m2_1 (.i0(t[1]), .i1(1'b0), .s(sh[1]), .y(y[1]));
  mux2_gl m2_2 (.i0(t[2]), .i1(t[0]), .s(sh[1]), .y(y[2]));
  mux2_gl m2_3 (.i0(t[3]), .i1(t[1]), .s(sh[1]), .y(y[3]));
endmodule
