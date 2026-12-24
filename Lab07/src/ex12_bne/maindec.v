// maindec: main decoder (Harris & Harris, Table 7.5)
//   op      instr  RegWrite RegDst ALUSrc Branch MemWrite MemtoReg Jump ALUOp
//   000000  R-type    1       1      0      0      0        0      0    10
//   100011  lw        1       0      1      0      0        1      0    00
//   101011  sw        0       0      1      0      1        0      0    00
//   000100  beq       0       0      0      1      0        0      0    01
//   000101  bne       0       0      0      0      0        0      0    01   (Bne = 1)
//   001000  addi      1       0      1      0      0        0      0    00
//   000010  j         0       0      0      0      0        0      1    00
//   (don't-cares of Table 7.5 are set to 0, so that a bubble decodes to all zeros)
module maindec (input  [5:0] op,
                output       memtoreg, memwrite,
                output       branch, alusrc,
                output       regdst, regwrite,
                output       jump, bne,
                output [1:0] aluop);
  reg [9:0] controls;
  assign {regwrite, regdst, alusrc, branch, memwrite,
          memtoreg, jump, aluop, bne} = controls;
  always @(*)
    case (op)
      6'b000000: controls = 10'b1100000100; // R-type (also an all-zero bubble, see note)
      6'b100011: controls = 10'b1010010000; // lw
      6'b101011: controls = 10'b0010100000; // sw
      6'b000100: controls = 10'b0001000010; // beq
      6'b000101: controls = 10'b0000000011; // bne (new)
      6'b001000: controls = 10'b1010000000; // addi
      6'b000010: controls = 10'b0000001000; // j
      default:   controls = 10'b0000000000; // unsupported opcode: no operation
    endcase
endmodule
