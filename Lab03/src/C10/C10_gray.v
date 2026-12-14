// C10 - Binary-to-Gray and Gray-to-binary code converters (4 bits)
`timescale 1ns/1ps
//       Gray:   g3 = b3,  g2 = b3 ^ b2,  g1 = b2 ^ b1,  g0 = b1 ^ b0
//       binary: b3 = g3,  b2 = b3 ^ g2,  b1 = b2 ^ g1,  b0 = b1 ^ g0   (a chain)
module bin2gray_gl (input [3:0] b, output [3:0] g);
  buf g_g3 (g[3], b[3]);
  xor g_g2 (g[2], b[3], b[2]);
  xor g_g1 (g[1], b[2], b[1]);
  xor g_g0 (g[0], b[1], b[0]);
endmodule

module gray2bin_gl (input [3:0] g, output [3:0] b);
  buf g_b3 (b[3], g[3]);
  xor g_b2 (b[2], b[3], g[2]);
  xor g_b1 (b[1], b[2], g[1]);
  xor g_b0 (b[0], b[1], g[0]);
endmodule

module gray_top (input [3:0] b, output [3:0] g, b_back);
  bin2gray_gl u1 (.b(b), .g(g));
  gray2bin_gl u2 (.g(g), .b(b_back));
endmodule
