// G2 - Capstone: a 4-bit accumulator datapath, the core of a simple CPU
`timescale 1ns/1ps
//      every rising clock edge with en = 1:  acc <= acc OP din   (op as in alu4_gl: 00 AND, 01 OR, 10 ADD, 11 SUB)
//      the ALU flags are combinational outputs of the current operation
//      uses alu4_gl (C12) and reg4_gl (E1)
module acc4_gl (input [3:0] din, input [1:0] op, input en, clk, clrn,
                output [3:0] acc, output cout, v, zero);
  wire [3:0] alu_y;
  alu4_gl u_alu (.a(acc), .b(din), .op(op), .y(alu_y), .cout(cout), .v(v), .zero(zero));
  reg4_gl u_reg (.din(alu_y), .load(en), .clk(clk), .clrn(clrn), .q(acc));
endmodule
