// G1 - Fixed Lab 1 modules (corrected from G1_lab1_buggy.v)
`timescale 1ns/1ps
module full_adder_STRU(A, B, Cin, Sum, Carry);
  output Sum, Carry;
  input A, B, Cin;
  wire x, y, z;
  xor g1(x, A, B);
  xor g2(Sum, x, Cin);
  and g3(y, x, Cin);
  and g4(z, A, B);
  or  g5(Carry, z, y);
endmodule

module full_adder_BH1 (input wire A, B, Cin, output reg S, output reg Cout);
  always @(A or B or Cin)
  begin
    case ({A, B, Cin})
      3'b000: begin S = 0; Cout = 0; end
      3'b001: begin S = 1; Cout = 0; end
      3'b010: begin S = 1; Cout = 0; end
      3'b011: begin S = 0; Cout = 1; end
      3'b100: begin S = 1; Cout = 0; end
      3'b101: begin S = 0; Cout = 1; end
      3'b110: begin S = 0; Cout = 1; end
      3'b111: begin S = 1; Cout = 1; end
    endcase
  end
endmodule

module mux41beh_v1(in, s, y);
  output y;
  input [3:0] in;
  input [1:0] s;
  reg y;
  always @(in, s)
  begin
    if      (s[1]==0 && s[0]==0) y = in[0];
    else if (s[1]==0 && s[0]==1) y = in[1];
    else if (s[1]==1 && s[0]==0) y = in[2];
    else                         y = in[3];
  end
endmodule

module allgate_BH (a, b, yand, yor, ynot, ynand, ynor, yxor, yxnor);
  input a, b;
  output yand, yor, ynot, ynand, ynor, yxor, yxnor;
  reg yand, yor, ynot, ynand, ynor, yxor, yxnor;
  always @(*)
  begin
    yand  = a & b;
    yor   = a | b;
    ynot  = ~a;
    ynand = ~(a & b);
    ynor  = ~(a | b);
    yxor  = a ^ b;
    yxnor = ~(a ^ b);
  end
endmodule

module lab1_ex1(SW, LEDG, LEDR);
  input [17:0] SW;
  output [7:0] LEDG;
  output [17:0] LEDR;
  assign LEDR = SW;
  allgate_BH DUT(
    .a(SW[1]),
    .b(SW[2]),
    .yand(LEDG[6]),
    .yor(LEDG[5]),
    .ynot(LEDG[4]),
    .ynand(LEDG[3]),
    .ynor(LEDG[2]),
    .yxor(LEDG[1]),
    .yxnor(LEDG[0])
  );
endmodule
