// B10 - 4 x 4 unsigned array multiplier (book Section 6.4): 16 AND gates and three rows of 4-bit adders
`timescale 1ns/1ps
//       row j adds partial product j (a & b_j) to the shifted running sum; uses rca4_gl (B5)
module mult4x4_gl (input [3:0] a, b, output [7:0] p);
  wire [3:0] pp0, pp1, pp2, pp3;     // pp_j[i] = a[i] & b[j]
  wire [3:0] s1, s2, s3;
  wire c1, c2, c3;

  and g_pp00 (pp0[0], a[0], b[0]);
  and g_pp01 (pp0[1], a[1], b[0]);
  and g_pp02 (pp0[2], a[2], b[0]);
  and g_pp03 (pp0[3], a[3], b[0]);

  and g_pp10 (pp1[0], a[0], b[1]);
  and g_pp11 (pp1[1], a[1], b[1]);
  and g_pp12 (pp1[2], a[2], b[1]);
  and g_pp13 (pp1[3], a[3], b[1]);

  and g_pp20 (pp2[0], a[0], b[2]);
  and g_pp21 (pp2[1], a[1], b[2]);
  and g_pp22 (pp2[2], a[2], b[2]);
  and g_pp23 (pp2[3], a[3], b[2]);

  and g_pp30 (pp3[0], a[0], b[3]);
  and g_pp31 (pp3[1], a[1], b[3]);
  and g_pp32 (pp3[2], a[2], b[3]);
  and g_pp33 (pp3[3], a[3], b[3]);

  buf g_p0 (p[0], pp0[0]);

  rca4_gl r1 (.a(pp1), .b({1'b0, pp0[3:1]}), .cin(1'b0), .s(s1), .cout(c1));
  buf g_p1 (p[1], s1[0]);

  rca4_gl r2 (.a(pp2), .b({c1, s1[3:1]}),    .cin(1'b0), .s(s2), .cout(c2));
  buf g_p2 (p[2], s2[0]);

  rca4_gl r3 (.a(pp3), .b({c2, s2[3:1]}),    .cin(1'b0), .s(s3), .cout(c3));
  buf g_p3 (p[3], s3[0]);
  buf g_p4 (p[4], s3[1]);
  buf g_p5 (p[5], s3[2]);
  buf g_p6 (p[6], s3[3]);
  buf g_p7 (p[7], c3);
endmodule
