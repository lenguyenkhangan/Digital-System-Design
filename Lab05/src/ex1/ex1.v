`timescale 1ns/1ps
// ============================================================================
// LAB 5 - EXPERIMENT 1: BUILDING BLOCKS (all modules in one file)
// ============================================================================

// ---------------- mux2: 2-to-1 multiplexer, WIDTH bits ----------------
module mux2 #(parameter WIDTH = 32)
            (input  [WIDTH-1:0] d0, d1,
             input              s,
             output [WIDTH-1:0] y);
  assign y = s ? d1 : d0;
endmodule

// ---------------- adder: 32-bit adder (PC + 4, branch target) ----------------
module adder (input  [31:0] a, b,
              output [31:0] y);
  assign y = a + b;
endmodule

// ---------------- sl2: shift left by 2 ----------------
module sl2 (input  [31:0] a,
            output [31:0] y);
  assign y = {a[29:0], 2'b00};
endmodule

// ---------------- signext: 16 -> 32 bit sign extension ----------------
module signext (input  [15:0] a,
                output [31:0] y);
  assign y = {{16{a[15]}}, a};
endmodule

// ---------------- flopr: register with async reset ----------------
module flopr #(parameter WIDTH = 32)
             (input                  clk, reset,
              input      [WIDTH-1:0] d,
              output reg [WIDTH-1:0] q);
  always @(posedge clk or posedge reset)
    if (reset) q <= 0;
    else       q <= d;
endmodule

// ---------------- flopenr: register with async reset + enable (PC) ----------------
module flopenr #(parameter WIDTH = 32)
               (input                  clk, reset, en,
                input      [WIDTH-1:0] d,
                output reg [WIDTH-1:0] q);
  always @(posedge clk or posedge reset)
    if (reset)   q <= 0;
    else if (en) q <= d;
endmodule

// ---------------- regfile: 32 x 32-bit, 3 read ports, 1 write port ----------------
module regfile (input         clk,
                input         we3,
                input  [4:0]  ra1, ra2, wa3,
                input  [31:0] wd3,
                output [31:0] rd1, rd2,
                input  [4:0]  ra3,
                output [31:0] rd3);
  reg [31:0] rf [31:0];

  always @(posedge clk)
    if (we3) rf[wa3] <= wd3;

  assign rd1 = (ra1 != 0) ? rf[ra1] : 32'b0;
  assign rd2 = (ra2 != 0) ? rf[ra2] : 32'b0;
  assign rd3 = (ra3 != 0) ? rf[ra3] : 32'b0;
endmodule

// ---------------- alu: 32-bit ALU ----------------
//   000 AND, 001 OR, 010 ADD, 110 SUB, 111 SLT
module alu (input      [31:0] a, b,
            input      [2:0]  alucontrol,
            output reg [31:0] result,
            output            zero);
  wire [31:0] bb  = alucontrol[2] ? ~b : b;               // invert b for sub, slt
  wire [31:0] sum = a + bb + alucontrol[2];               // a + ~b + 1 = a - b
  wire        ovf = (a[31] ^ b[31]) & (a[31] ^ sum[31]);  // overflow of a - b

  always @(*)
    case (alucontrol[1:0])
      2'b00: result = a & bb;
      2'b01: result = a | bb;
      2'b10: result = sum;
      2'b11: result = {31'b0, sum[31] ^ ovf};             // slt with overflow fix
    endcase

  assign zero = (result == 32'b0);
endmodule

// ---------------- aludec: ALU decoder ----------------
module aludec (input      [5:0] funct,
               input      [1:0] aluop,
               output reg [2:0] alucontrol);
  always @(*)
    case (aluop)
      2'b00: alucontrol = 3'b010;            // add (lw, sw, addi)
      2'b01: alucontrol = 3'b110;            // sub (beq)
      default: case (funct)                  // R-type
        6'b100000: alucontrol = 3'b010;      // add
        6'b100010: alucontrol = 3'b110;      // sub
        6'b100100: alucontrol = 3'b000;      // and
        6'b100101: alucontrol = 3'b001;      // or
        6'b101010: alucontrol = 3'b111;      // slt
        default:   alucontrol = 3'bxxx;
      endcase
    endcase
endmodule

// ---------------- maindec: main decoder ----------------
//   controls = {regwrite, regdst, alusrc, branch, memwrite, memtoreg, jump, aluop[1:0]}
module maindec (input  [5:0] op,
                output       memtoreg, memwrite, branch, alusrc,
                output       regdst, regwrite, jump,
                output [1:0] aluop);
  reg [8:0] controls;
  assign {regwrite, regdst, alusrc, branch, memwrite,
          memtoreg, jump, aluop} = controls;

  always @(*)
    case (op)
      6'b000000: controls = 9'b110000010;  // R-type
      6'b100011: controls = 9'b101001000;  // lw
      6'b101011: controls = 9'b001010000;  // sw
      6'b000100: controls = 9'b000100001;  // beq
      6'b001000: controls = 9'b101000000;  // addi
      6'b000010: controls = 9'b000000100;  // j
      default:   controls = 9'bxxxxxxxxx;  // illegal opcode
    endcase
endmodule

// ---------------- imem: instruction memory, 64 words ----------------
module imem #(parameter FILE = "memfile.dat")
            (input  [5:0]  a,
             output [31:0] rd);
  reg [31:0] RAM [0:63];
    initial $readmemh("memfile.dat", RAM);
  assign rd = RAM[a];
endmodule

// ---------------- dmem: data memory, 64 words ----------------
module dmem (input         clk, we,
             input  [31:0] a, wd,
             output [31:0] rd,
             input  [5:0]  a2,
             output [31:0] rd2);
  reg [31:0] RAM [0:63];
  integer i;
  initial for (i = 0; i < 64; i = i + 1) RAM[i] = 32'b0;
  assign rd  = RAM[a[7:2]];
  assign rd2 = RAM[a2];
  always @(posedge clk)
    if (we) RAM[a[7:2]] <= wd;
endmodule