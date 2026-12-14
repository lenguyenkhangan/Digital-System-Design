// B9 - 2 x 2 unsigned array multiplier: 4 AND gates (partial products) and 2 half adders
`timescale 1ns/1ps
//      p = a * b, p is 4 bits
module mult2x2_gl (input [1:0] a, b, output [3:0] p);
  wire pp00, pp01, pp10, pp11, c1;
  and g_pp00 (pp00, a[0], b[0]);
  and g_pp01 (pp01, a[0], b[1]);
  and g_pp10 (pp10, a[1], b[0]);
  and g_pp11 (pp11, a[1], b[1]);

  buf           g_p0 (p[0], pp00);
  half_adder_gl ha1  (.a(pp10), .b(pp01), .s(p[1]), .c(c1));
  half_adder_gl ha2  (.a(pp11), .b(c1),   .s(p[2]), .c(p[3]));
endmodule
