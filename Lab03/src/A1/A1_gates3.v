// A1 - All basic gates with three inputs (built-in primitives)
`timescale 1ns/1ps
module gates3_gl (input a, b, c,
                  output y_and, y_or, y_nand, y_nor, y_xor, y_xnor, y_not, y_buf);
  and  g_and  (y_and,  a, b, c);
  or   g_or   (y_or,   a, b, c);
  nand g_nand (y_nand, a, b, c);
  nor  g_nor  (y_nor,  a, b, c);
  xor  g_xor  (y_xor,  a, b, c);
  xnor g_xnor (y_xnor, a, b, c);
  not  g_not  (y_not,  a);
  buf  g_buf  (y_buf,  a);
endmodule
