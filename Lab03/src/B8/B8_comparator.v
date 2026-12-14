// B8 - 4-bit magnitude comparator (extension of book Example 3.4, Equation 3.2)
`timescale 1ns/1ps
//      e_i = (a_i ^ b_i)'  (bit i equal)
//      lt = a3'b3 + e3 a2'b2 + e3 e2 a1'b1 + e3 e2 e1 a0'b0
//      eq = e3 e2 e1 e0
//      gt = a3 b3' + e3 a2 b2' + e3 e2 a1 b1' + e3 e2 e1 a0 b0'
module cmp4_gl (input [3:0] a, b, output lt, eq, gt);
  wire [3:0] e, an, bn;
  wire l3, l2, l1, l0, g3, g2, g1, g0;

  xnor g_e0 (e[0], a[0], b[0]);
  xnor g_e1 (e[1], a[1], b[1]);
  xnor g_e2 (e[2], a[2], b[2]);
  xnor g_e3 (e[3], a[3], b[3]);

  not g_an0 (an[0], a[0]);
  not g_an1 (an[1], a[1]);
  not g_an2 (an[2], a[2]);
  not g_an3 (an[3], a[3]);

  not g_bn0 (bn[0], b[0]);
  not g_bn1 (bn[1], b[1]);
  not g_bn2 (bn[2], b[2]);
  not g_bn3 (bn[3], b[3]);

  and g_l3 (l3, an[3], b[3]);
  and g_l2 (l2, e[3], an[2], b[2]);
  and g_l1 (l1, e[3], e[2], an[1], b[1]);
  and g_l0 (l0, e[3], e[2], e[1], an[0], b[0]);
  or  g_lt (lt, l3, l2, l1, l0);

  and g_eq (eq, e[3], e[2], e[1], e[0]);

  and g_g3 (g3, a[3], bn[3]);
  and g_g2 (g2, e[3], a[2], bn[2]);
  and g_g1 (g1, e[3], e[2], a[1], bn[1]);
  and g_g0 (g0, e[3], e[2], e[1], a[0], bn[0]);
  or  g_gt (gt, g3, g2, g1, g0);
endmodule
