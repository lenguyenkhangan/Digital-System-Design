`timescale 1ns/1ps
// lab8_ex2: Lab 8 - Lab Exercise 2 (extend unit) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as lab2_demo (code/fpga/lab_demos.v), re-mapped to the DE2 pins:
//   SW[5:2]  = instruction number (0..15, table below), SW[1:0] = ImmSrc (00 I, 01 S, 10 B, 11 J)
//   SW[17]   = 0: HEX7..HEX0 = ImmExt (all 32 bits; the DE2 has 8 digits, the manual shows only [15:0])
//              1: HEX7..HEX0 = the selected instruction word (to check the fields by hand)
//   LEDR[9]  = ImmExt[31] (sign bit, as the manual), LEDR[17] = SW17 (display mode)
//   LEDG[5:2] = instruction number, LEDG[1:0] = ImmSrc
//   instructions:  0 addi x2,x0,5   1 addi x7,x3,-9   2 lw x2,96(x0)   3 sw x7,84(x3)
//                  4 sw x2,0x20(x3) 5 beq x5,x7,+48   6 beq x4,x0,+8   7 beq x2,x2,-4
//                  8 jal x3,+8      9 jal x1,-8      10 addi x3,x0,12 11 addi x2,x0,1
//                 12 addi x0,x0,-2048 13 addi x0,x0,2047 14 beq x0,x0,-4096 15 jal x1,-1048576
module lab8_ex2 (input         CLOCK_50,
                 input  [3:0]  KEY,
                 input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  reg  [31:0] instr;
  wire [31:0] immext, show;

  // the 16 instructions of lab2_demo
  always @(*)
    case (SW[5:2])
      4'd0:  instr = 32'h00500113;  4'd1:  instr = 32'hFF718393;  4'd2:  instr = 32'h06002103;  4'd3:  instr = 32'h0471AA23;
      4'd4:  instr = 32'h0221A023;  4'd5:  instr = 32'h02728863;  4'd6:  instr = 32'h00020463;  4'd7:  instr = 32'hFE210EE3;
      4'd8:  instr = 32'h008001EF;  4'd9:  instr = 32'hFF9FF0EF;  4'd10: instr = 32'h00C00193;  4'd11: instr = 32'h00100113;
      4'd12: instr = 32'h80000013;  4'd13: instr = 32'h7FF00013;  4'd14: instr = 32'h80000063;  default: instr = 32'h800000EF;
    endcase

  extend DUT (.instr(instr[31:7]), .immsrc(SW[1:0]), .immext(immext));

  assign show = SW[17] ? instr : immext;
  hex7seg h0 (.x(show[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(show[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(show[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(show[15:12]), .seg(HEX3));
  hex7seg h4 (.x(show[19:16]), .seg(HEX4));
  hex7seg h5 (.x(show[23:20]), .seg(HEX5));
  hex7seg h6 (.x(show[27:24]), .seg(HEX6));
  hex7seg h7 (.x(show[31:28]), .seg(HEX7));

  assign LEDR = {SW[17], 7'b0, immext[31], 9'b0};
  assign LEDG = {3'b0, SW[5:0]};
endmodule
