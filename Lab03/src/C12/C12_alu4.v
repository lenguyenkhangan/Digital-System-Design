// C12 - 4-bit ALU (book Section 17.6), the heart of a CPU
`timescale 1ns/1ps
//       op = 00 AND, 01 OR, 10 ADD, 11 SUB ; flags: cout (carry), v (overflow, ADD/SUB), zero
//       uses addsub4_gl (B6), mux4_gl (C2); m of the adder/subtractor = op[0]
module alu4_gl (input [3:0] a, b, input [1:0] op, output [3:0] y, output cout, v, zero);
  wire [3:0] yand, yor, ysum;
  wire c_as, v_as;

  and g_and0 (yand[0], a[0], b[0]);
  and g_and1 (yand[1], a[1], b[1]);
  and g_and2 (yand[2], a[2], b[2]);
  and g_and3 (yand[3], a[3], b[3]);

  or  g_or0  (yor[0],  a[0], b[0]);
  or  g_or1  (yor[1],  a[1], b[1]);
  or  g_or2  (yor[2],  a[2], b[2]);
  or  g_or3  (yor[3],  a[3], b[3]);

  addsub4_gl u_as (.a(a), .b(b), .m(op[0]), .s(ysum), .cout(c_as), .v(v_as));

  mux4_gl m0 (.d({ysum[0], ysum[0], yor[0], yand[0]}), .s(op), .y(y[0]));
  mux4_gl m1 (.d({ysum[1], ysum[1], yor[1], yand[1]}), .s(op), .y(y[1]));
  mux4_gl m2 (.d({ysum[2], ysum[2], yor[2], yand[2]}), .s(op), .y(y[2]));
  mux4_gl m3 (.d({ysum[3], ysum[3], yor[3], yand[3]}), .s(op), .y(y[3]));

  and g_cout (cout, op[1], c_as);
  and g_v    (v,    op[1], v_as);
  nor g_zero (zero, y[3], y[2], y[1], y[0]);
endmodule
