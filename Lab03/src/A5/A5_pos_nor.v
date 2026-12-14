// A5 - Product of sums with NOR gates only (book Example 3.1)
`timescale 1ns/1ps
//      z1 = (x1 + x2')(x2 + x3 + x4')(x1' + x3' + x4)
module pos_nor (input x1, x2, x3, x4, output z1);
  wire x1n, x2n, x3n, x4n, s1, s2, s3;
  nor g_inv1 (x1n, x1, x1);
  nor g_inv2 (x2n, x2, x2);
  nor g_inv3 (x3n, x3, x3);
  nor g_inv4 (x4n, x4, x4);

  nor g_s1   (s1,  x1,  x2n);
  nor g_s2   (s2,  x2,  x3,  x4n);
  nor g_s3   (s3,  x1n, x3n, x4);

  nor g_out  (z1,  s1, s2, s3);
endmodule
