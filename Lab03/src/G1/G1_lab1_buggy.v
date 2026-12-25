`timescale 1ns/1ps
// G1 - Code copied from the Lab 1 manual. It contains bugs. Find them all, fix them, and prove the fix by simulation.
module full_adder_STRU(a,b,cin,Cum,Carry);
output Sum,Carry;
input A,B,Cin;
wire x,y,z;
xor g1(x,A,B);
xor g2(Sum,x,Cin);
and g3(y,x,Cin);
and g4(z,A,B);
or g5(Carry,x,y);
endmodule
full_adder_BH1 (input wire A, B, Cin, output reg S, output reg Cout);
always @(A or B or Cin)
begin
  case (A | B | Cin)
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
module mux41beh_v1(in,s,y);
output y;
input [3:0] in;
input [1:0] s;
reg y;
always @(in,s)
begin
  if (s[0]==0&s[1]==0) y <= in[0];
  else if (s[0]==0&s[1]==1) y <= in[1];
  else if (s[0]==1&s[1]==0) y <= in[2];
  else y <= in[3];
end
endmodule
module allgate_BH (a, b, yand, yor, ynot, ynand, ynor, yxor, yxnor);
input a, b;
output yand, yor, ynot, ynand, ynor, yxor, yxnor;
reg yand, yor, ynot, ynand, ynor, yxor, yxnor;
always @(*)
begin
  assign yand = a & b;
  assign yor = a | b;
  assign ynot = ~a;
  assign ynand = ~(a & b);
  assign ynor = ~(a | b);
  assign yxor = a ^ b;
  assign yxnor = ~(a ^ b);
end
endmodule
module lab1_ex1(SW,LEDG,LEDR);
input [17:0] SW;
output [7:0] LEDG;
output [17:0] LEDR;
assign LEDR = SW;
allgate_BH DUT(SW[1],SW[2],LEDG[5],LEDG[4],LEDG[3],LEDG[2],LEDG[1],LEDG[0]);
endmodule
