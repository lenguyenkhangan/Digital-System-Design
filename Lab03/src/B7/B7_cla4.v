// B7 - 4-bit carry-lookahead adder (book Section 4.2), two-level carry logic
`timescale 1ns/1ps
//      g_i = a_i b_i, p_i = a_i ^ b_i, s_i = p_i ^ c_i
//      c1 = g0 + p0 c0
//      c2 = g1 + p1 g0 + p1 p0 c0
//      c3 = g2 + p2 g1 + p2 p1 g0 + p2 p1 p0 c0
//      c4 = g3 + p3 g2 + p3 p2 g1 + p3 p2 p1 g0 + p3 p2 p1 p0 c0
module cla4_gl (input [3:0] a, b, input c0, output [3:0] s, output c4);
  wire [3:0] g, p;
  wire c1, c2, c3;
  wire t10, t20, t21, t30, t31, t32, t40, t41, t42, t43;

  and g_g0 (g[0], a[0], b[0]);
  and g_g1 (g[1], a[1], b[1]);
  and g_g2 (g[2], a[2], b[2]);
  and g_g3 (g[3], a[3], b[3]);

  xor g_p0 (p[0], a[0], b[0]);
  xor g_p1 (p[1], a[1], b[1]);
  xor g_p2 (p[2], a[2], b[2]);
  xor g_p3 (p[3], a[3], b[3]);

  // c1
  and g_t10 (t10, p[0], c0);
  or  g_c1  (c1,  g[0], t10);

  // c2
  and g_t21 (t21, p[1], g[0]);
  and g_t20 (t20, p[1], p[0], c0);
  or  g_c2  (c2,  g[1], t21, t20);

  // c3
  and g_t32 (t32, p[2], g[1]);
  and g_t31 (t31, p[2], p[1], g[0]);
  and g_t30 (t30, p[2], p[1], p[0], c0);
  or  g_c3  (c3,  g[2], t32, t31, t30);

  // c4
  and g_t43 (t43, p[3], g[2]);
  and g_t42 (t42, p[3], p[2], g[1]);
  and g_t41 (t41, p[3], p[2], p[1], g[0]);
  and g_t40 (t40, p[3], p[2], p[1], p[0], c0);
  or  g_c4  (c4,  g[3], t43, t42, t41, t40);

  // sum
  xor g_s0 (s[0], p[0], c0);
  xor g_s1 (s[1], p[1], c1);
  xor g_s2 (s[2], p[2], c2);
  xor g_s3 (s[3], p[3], c3);
endmodule
