// B12 - 4-bit incrementer (half-adder chain) and two's complement negator (invert, then increment)
`timescale 1ns/1ps
module inc4_gl (input [3:0] a, output [3:0] y, output cout);
  wire c1, c2, c3;
  half_adder_gl ha0 (.a(a[0]), .b(1'b1), .s(y[0]), .c(c1));
  half_adder_gl ha1 (.a(a[1]), .b(c1),   .s(y[1]), .c(c2));
  half_adder_gl ha2 (.a(a[2]), .b(c2),   .s(y[2]), .c(c3));
  half_adder_gl ha3 (.a(a[3]), .b(c3),   .s(y[3]), .c(cout));
endmodule

module neg4_gl (input [3:0] a, output [3:0] y);
  wire [3:0] an;
  wire c;
  not g0 (an[0], a[0]);
  not g1 (an[1], a[1]);
  not g2 (an[2], a[2]);
  not g3 (an[3], a[3]);
  inc4_gl u_inc (.a(an), .y(y), .cout(c));
endmodule

module incneg_top (input [3:0] a, output [3:0] inc, neg, output cout);
  inc4_gl u1 (.a(a), .y(inc), .cout(cout));
  neg4_gl u2 (.a(a), .y(neg));
endmodule
