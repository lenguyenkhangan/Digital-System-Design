`timescale 1ns/1ps
// maindec: main decoder - opcode -> control signals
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
`timescale 1ns/1ps
// aludec: ALU decoder - ALUOp from the main decoder + funct -> alucontrol
//   aluop = 00 : add (lw, sw, addi)      aluop = 01 : subtract (beq)
//   aluop = 1x : look at funct (R-type)
module aludec (input      [5:0] funct,
               input      [1:0] aluop,
               output reg [2:0] alucontrol);
  always @(*)
    case (aluop)
      2'b00: alucontrol = 3'b010;            // add
      2'b01: alucontrol = 3'b110;            // sub
      default: case (funct)                  // R-type
        6'b100000: alucontrol = 3'b010;      // add
        6'b100010: alucontrol = 3'b110;      // sub
        6'b100100: alucontrol = 3'b000;      // and
        6'b100101: alucontrol = 3'b001;      // or
        6'b101010: alucontrol = 3'b111;      // slt
        default:   alucontrol = 3'bxxx;      // unknown funct
      endcase
    endcase
endmodule
`timescale 1ns/1ps
// controller: main decoder + ALU decoder + branch logic
//   branch is also an output so that the board can show it on an LED
module controller (input  [5:0] op, funct,
                   input        zero,
                   output       memtoreg, memwrite,
                   output       pcsrc, alusrc,
                   output       regdst, regwrite,
                   output       jump,
                   output [2:0] alucontrol,
                   output       branch);
  wire [1:0] aluop;
  maindec md (.op(op), .memtoreg(memtoreg), .memwrite(memwrite), .branch(branch),
              .alusrc(alusrc), .regdst(regdst), .regwrite(regwrite), .jump(jump),
              .aluop(aluop));
  aludec  ad (.funct(funct), .aluop(aluop), .alucontrol(alucontrol));
  assign pcsrc = branch & zero;    // beq taken when a - b == 0
endmodule
