// B5 - 4-bit ripple-carry adder (Lab 1 Experiment 4) and 8-bit adder from two 4-bit adders
`timescale 1ns/1ps
//      uses full_adder_gl from B2
module rca4_gl (input [3:0] a, b, input cin, output [3:0] s, output cout);
  wire c1, c2, c3;
  full_adder_gl fa0 (.a(a[0]), .b(b[0]), .cin(cin), .s(s[0]), .cout(c1));
  full_adder_gl fa1 (.a(a[1]), .b(b[1]), .cin(c1),  .s(s[1]), .cout(c2));
  full_adder_gl fa2 (.a(a[2]), .b(b[2]), .cin(c2),  .s(s[2]), .cout(c3));
  full_adder_gl fa3 (.a(a[3]), .b(b[3]), .cin(c3),  .s(s[3]), .cout(cout));
endmodule

module rca8_gl (input [7:0] a, b, input cin, output [7:0] s, output cout);
  wire c4;
  rca4_gl rca_lo (.a(a[3:0]), .b(b[3:0]), .cin(cin), .s(s[3:0]), .cout(c4));
  rca4_gl rca_hi (.a(a[7:4]), .b(b[7:4]), .cin(c4),  .s(s[7:4]), .cout(cout));
endmodule
