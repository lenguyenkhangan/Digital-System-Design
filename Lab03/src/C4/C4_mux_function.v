// C4 - Implementing a Boolean function with a multiplexer (book Examples 2.12 - 2.13, map-entered variable)
`timescale 1ns/1ps
//      F(A,B,C) = sum of minterms (1, 2, 6, 7).  A, B drive the select lines; C becomes a data input:
//      AB = 00 -> F = C,  AB = 01 -> F = C',  AB = 10 -> F = 0,  AB = 11 -> F = 1
module mux_func (input A, B, C, output F);
  wire Cn;
  not     g_cn  (Cn, C);
  mux4_gl u_mux (.d({1'b1, 1'b0, Cn, C}), .s({A, B}), .y(F));
endmodule
