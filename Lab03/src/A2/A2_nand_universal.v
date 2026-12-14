// A2 - NAND is a universal gate: NOT, AND, OR, NOR and XOR built from 2-input NAND gates only
`timescale 1ns/1ps
module nand_universal (input a, b,
                       output y_not, y_and, y_or, y_nor, y_xor);
  wire n_ab, na, nb, n_or, x1, x2;
  // NOT
  nand g_not  (y_not, a, a);
  // AND
  nand g_and1 (n_ab,  a, b);
  nand g_and2 (y_and, n_ab, n_ab);
  // OR & NOR
  nand g_na   (na,    a, a);
  nand g_nb   (nb,    b, b);
  nand g_or   (y_or,  na, nb);
  nand g_nor  (y_nor, y_or, y_or);
  // XOR
  nand g_xor1 (x1,    a, n_ab);
  nand g_xor2 (x2,    b, n_ab);
  nand g_xor3 (y_xor, x1, x2);
endmodule
