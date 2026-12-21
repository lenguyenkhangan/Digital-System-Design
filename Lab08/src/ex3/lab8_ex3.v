`timescale 1ns/1ps
// lab8_ex3: Lab 8 - Lab Exercise 3 (ALU as a 3-bit signed calculator) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as lab3_demo (code/fpga/lab_demos.v), re-mapped to the DE2 pins:
//   SW[2:0] = a, SW[5:3] = b (two's complement, -4..3, sign-extended to 32 bits)
//   SW[8:6] = ALUControl (000 add, 001 sub, 010 and, 011 or, 101 slt)
//   HEX3..HEX0 = result[15:0] (negative results appear as FFFx)       (as the manual)
//   LEDR[9] = zero, LEDR[2:0] = result[2:0]                            (as the manual)
//   Extra (the DE2 has 8 digits): HEX7..HEX6 = a[7:0], HEX5..HEX4 = b[7:0] (e.g. -4 = FC),
//   LEDG[2:0] = ALUControl
module lab8_ex3 (input         CLOCK_50,
                 input  [3:0]  KEY,
                 input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [31:0] a = {{29{SW[2]}}, SW[2:0]};
  wire [31:0] b = {{29{SW[5]}}, SW[5:3]};
  wire [2:0]  alucontrol = SW[8:6];
  wire [31:0] result;
  wire        zero;

  alu DUT (.a(a), .b(b), .alucontrol(alucontrol), .result(result), .zero(zero));

  hex7seg h0 (.x(result[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(result[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(result[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(result[15:12]), .seg(HEX3));
  hex7seg h4 (.x(b[3:0]),        .seg(HEX4));
  hex7seg h5 (.x(b[7:4]),        .seg(HEX5));
  hex7seg h6 (.x(a[3:0]),        .seg(HEX6));
  hex7seg h7 (.x(a[7:4]),        .seg(HEX7));

  assign LEDR = {8'b0, zero, 6'b0, result[2:0]};
  assign LEDG = {6'b0, alucontrol};
endmodule
