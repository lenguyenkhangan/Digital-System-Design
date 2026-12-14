// C6 - Decoders with enable: 2:4, 3:8 (book Example 3.3, Table 2.7) and 4:16 built from two 3:8
`timescale 1ns/1ps
module dec2to4_gl (input [1:0] a, input en, output [3:0] y);
  wire a0n, a1n;
  not g_a0n (a0n, a[0]);
  not g_a1n (a1n, a[1]);
  and g0 (y[0], en, a1n, a0n);
  and g1 (y[1], en, a1n, a[0]);
  and g2 (y[2], en, a[1], a0n);
  and g3 (y[3], en, a[1], a[0]);
endmodule

module dec3to8_gl (input [2:0] a, input en, output [7:0] y);
  wire [2:0] an;
  not g_a0n (an[0], a[0]);
  not g_a1n (an[1], a[1]);
  not g_a2n (an[2], a[2]);
  and g0 (y[0], en, an[2], an[1], an[0]);
  and g1 (y[1], en, an[2], an[1], a[0]);
  and g2 (y[2], en, an[2], a[1],  an[0]);
  and g3 (y[3], en, an[2], a[1],  a[0]);
  and g4 (y[4], en, a[2],  an[1], an[0]);
  and g5 (y[5], en, a[2],  an[1], a[0]);
  and g6 (y[6], en, a[2],  a[1],  an[0]);
  and g7 (y[7], en, a[2],  a[1],  a[0]);
endmodule

module dec4to16_gl (input [3:0] a, input en, output [15:0] y);
  wire a3n, en_lo, en_hi;
  not g_a3n   (a3n,   a[3]);
  and g_en_lo (en_lo, en, a3n);
  and g_en_hi (en_hi, en, a[3]);
  dec3to8_gl u_lo (.a(a[2:0]), .en(en_lo), .y(y[7:0]));
  dec3to8_gl u_hi (.a(a[2:0]), .en(en_hi), .y(y[15:8]));
endmodule
