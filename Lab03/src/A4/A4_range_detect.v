// A4 - Range detector (book Example 3.2): z1 = 1 when 3 < N <= 8 or 10 <= N < 15
`timescale 1ns/1ps
//      N = x1 x2 x3 x4 (x1 = MSB).  z1 = x1'x2 + x2x3' + x1x4' + x1x2'x3   (Equation 3.1)
//      Implementation: NAND-NAND (sum of products with NAND gates only)
module range_detect (input x1, x2, x3, x4, output z1);
  wire x1n, x2n, x3n, x4n, t1, t2, t3, t4;
  nand g_inv1 (x1n, x1, x1);
  nand g_inv2 (x2n, x2, x2);
  nand g_inv3 (x3n, x3, x3);
  nand g_inv4 (x4n, x4, x4);

  nand g_t1   (t1,  x1n, x2);
  nand g_t2   (t2,  x2,  x3n);
  nand g_t3   (t3,  x1,  x4n);
  nand g_t4   (t4,  x1,  x2n, x3);

  nand g_out  (z1,  t1, t2, t3, t4);
endmodule
