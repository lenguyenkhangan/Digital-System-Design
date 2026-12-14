// C1 - Gate-level 2:1 multiplexer (Lab 1 Experiment 5) and a 4-bit wide 2:1 multiplexer
`timescale 1ns/1ps
//      y = i0 s' + i1 s
module mux2_gl (input i0, i1, s, output y);
  wire sn, t0, t1;
  not g_not (sn, s);
  and g_t0  (t0, i0, sn);
  and g_t1  (t1, i1, s);
  or  g_out (y,  t0, t1);
endmodule

module mux2x4_gl (input [3:0] i0, i1, input s, output [3:0] y);
  mux2_gl m0 (.i0(i0[0]), .i1(i1[0]), .s(s), .y(y[0]));
  mux2_gl m1 (.i0(i0[1]), .i1(i1[1]), .s(s), .y(y[1]));
  mux2_gl m2 (.i0(i0[2]), .i1(i1[2]), .s(s), .y(y[2]));
  mux2_gl m3 (.i0(i0[3]), .i1(i1[3]), .s(s), .y(y[3]));
endmodule
