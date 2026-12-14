// C9 - BCD to 7-segment decoder for the DE2-115 HEX displays (segments are ACTIVE LOW: 0 = on)
`timescale 1ns/1ps
//      inputs A B C D (A = MSB), valid codes 0 - 9 (10 - 15 are don't-cares)
//      active-high minimized equations (book Example 3.10 derives segment a):
//      a = A + C + BD + B'D'        b = B' + C'D' + CD          c = B + C' + D
//      d = A + B'D' + B'C + CD' + BC'D                          e = B'D' + CD'
//      f = A + C'D' + BC' + BD'     g = A + B'C + BC' + CD'
//      hex[0] = segment a ... hex[6] = segment g ; hex[i] = NOT(segment)
module seg7_gl (input [3:0] bcd, output [6:0] hex);
  wire A = bcd[3], B = bcd[2], C = bcd[1], D = bcd[0];
  wire An, Bn, Cn, Dn;
  wire sa, sb, sc, sd, se, sf, sg;
  wire a1, a2, b1, b2, d1, d2, d3, d4, e1, e2, f1, f2, f3, g1, g2, g3;

  not g_an (An, A);
  not g_bn (Bn, B);
  not g_cn (Cn, C);
  not g_dn (Dn, D);

  // segment a = A + C + BD + B'D'
  and g_a1 (a1, B, D);
  and g_a2 (a2, Bn, Dn);
  or  g_sa (sa, A, C, a1, a2);

  // segment b = B' + C'D' + CD
  and g_b1 (b1, Cn, Dn);
  and g_b2 (b2, C, D);
  or  g_sb (sb, Bn, b1, b2);

  // segment c = B + C' + D
  or  g_sc (sc, B, Cn, D);

  // segment d = A + B'D' + B'C + CD' + BC'D
  and g_d1 (d1, Bn, Dn);
  and g_d2 (d2, Bn, C);
  and g_d3 (d3, C, Dn);
  and g_d4 (d4, B, Cn, D);
  or  g_sd (sd, A, d1, d2, d3, d4);

  // segment e = B'D' + CD'
  and g_e1 (e1, Bn, Dn);
  and g_e2 (e2, C, Dn);
  or  g_se (se, e1, e2);

  // segment f = A + C'D' + BC' + BD'
  and g_f1 (f1, Cn, Dn);
  and g_f2 (f2, B, Cn);
  and g_f3 (f3, B, Dn);
  or  g_sf (sf, A, f1, f2, f3);

  // segment g = A + B'C + BC' + CD'
  and g_g1 (g1, Bn, C);
  and g_g2 (g2, B, Cn);
  and g_g3 (g3, C, Dn);
  or  g_sg (sg, A, g1, g2, g3);

  // active low
  not g_h0 (hex[0], sa);
  not g_h1 (hex[1], sb);
  not g_h2 (hex[2], sc);
  not g_h3 (hex[3], sd);
  not g_h4 (hex[4], se);
  not g_h5 (hex[5], sf);
  not g_h6 (hex[6], sg);
endmodule
