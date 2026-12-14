// lab7_ex4: Lab 7 - Lab Exercise 4 (main decoder + ALU decoder) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as lab_demos LAB = 4, re-mapped to the DE2 pins:
//   SW[3:0] = instruction: 0 add, 1 sub, 2 and, 3 or, 4 slt, 5 lw, 6 sw, 7 beq, 8 addi, 9 j
//   LEDR[9:3] = RegWrite, RegDst, ALUSrc, Branch, MemWrite, MemtoReg, Jump
//   LEDR[2:0] = ALUControl
//   HEX3 = instruction number, HEX2 = ALUOp, HEX1 = ALUControl, HEX0 = 0   (as in the manual)
//   Extra: HEX7..HEX6 = opcode (hex), HEX5..HEX4 = funct (hex)
module lab7_ex4 (input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  reg  [5:0] op, funct;
  wire       memtoreg, memwrite, branch, alusrc, regdst, regwrite, jump;
  wire [1:0] aluop;
  wire [2:0] alucontrol;

  always @(*) begin
    funct = 6'b000000;
    case (SW[3:0])
      4'd0: begin op = 6'b000000; funct = 6'b100000; end   // add
      4'd1: begin op = 6'b000000; funct = 6'b100010; end   // sub
      4'd2: begin op = 6'b000000; funct = 6'b100100; end   // and
      4'd3: begin op = 6'b000000; funct = 6'b100101; end   // or
      4'd4: begin op = 6'b000000; funct = 6'b101010; end   // slt
      4'd5: op = 6'b100011;                                // lw
      4'd6: op = 6'b101011;                                // sw
      4'd7: op = 6'b000100;                                // beq
      4'd8: op = 6'b001000;                                // addi
      default: op = 6'b000010;                             // j (9..15)
    endcase
  end

  maindec md (op, memtoreg, memwrite, branch, alusrc, regdst, regwrite, jump, aluop);
  aludec  ad (funct, aluop, alucontrol);

  assign LEDR = {8'b0, regwrite, regdst, alusrc, branch, memwrite, memtoreg, jump, alucontrol};
  assign LEDG = 9'b0;

  hex7seg h0 (4'h0,               HEX0);
  hex7seg h1 ({1'b0, alucontrol}, HEX1);   // ALUControl
  hex7seg h2 ({2'b00, aluop},     HEX2);   // ALUOp
  hex7seg h3 (SW[3:0],            HEX3);   // instruction number
  hex7seg h4 (funct[3:0],         HEX4);   // extra: funct
  hex7seg h5 ({2'b00, funct[5:4]},HEX5);
  hex7seg h6 (op[3:0],            HEX6);   // extra: opcode
  hex7seg h7 ({2'b00, op[5:4]},   HEX7);
endmodule
