`timescale 1ns/1ps
// lab8_ex5: Lab 8 - Lab Exercise 5 (main decoder + ALU decoder) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as lab5_demo (code/fpga/lab_demos.v), re-mapped to the DE2 pins:
//   SW[3:0]  = instruction number 0..13 (table below)
//   SW[4]    = invert funct7b5 (extra: try sub <-> add, and addi with funct7b5 = 1)
//   LEDR[9:1] = {RegWrite, ImmSrc[1:0], ALUSrc, MemWrite, ResultSrc[1:0], Branch, Jump}   (as the manual)
//   HEX0      = ALUControl,   HEX7..HEX6 = instruction number                             (as the manual)
//   Extra (the DE2 has 8 digits): HEX5..HEX4 = op (hex), HEX3 = funct3, HEX2 = funct7b5, HEX1 = ALUOp
//                                 LEDG[4:3] = ALUOp, LEDG[2:0] = ALUControl
//   n : 0 lw  1 sw  2 add  3 sub  4 and  5 or  6 slt  7 beq  8 addi  9 andi  10 ori  11 slti  12 jal  13-15 bubble (op 0)
module lab8_ex5 (input         CLOCK_50,
                 input  [3:0]  KEY,
                 input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  reg  [6:0] op;
  reg  [2:0] f3;
  reg        f7t;
  wire       f7 = f7t ^ SW[4];
  wire [1:0] ResultSrc, ImmSrc, ALUOp;
  wire       MemWrite, Branch, ALUSrc, RegWrite, Jump;
  wire [2:0] ALUControl;

  always @(*)
    case (SW[3:0])
      4'd0:  {op, f3, f7t} = {7'b0000011, 3'b010, 1'b0};  // lw
      4'd1:  {op, f3, f7t} = {7'b0100011, 3'b010, 1'b0};  // sw
      4'd2:  {op, f3, f7t} = {7'b0110011, 3'b000, 1'b0};  // add
      4'd3:  {op, f3, f7t} = {7'b0110011, 3'b000, 1'b1};  // sub
      4'd4:  {op, f3, f7t} = {7'b0110011, 3'b111, 1'b0};  // and
      4'd5:  {op, f3, f7t} = {7'b0110011, 3'b110, 1'b0};  // or
      4'd6:  {op, f3, f7t} = {7'b0110011, 3'b010, 1'b0};  // slt
      4'd7:  {op, f3, f7t} = {7'b1100011, 3'b000, 1'b0};  // beq
      4'd8:  {op, f3, f7t} = {7'b0010011, 3'b000, 1'b0};  // addi
      4'd9:  {op, f3, f7t} = {7'b0010011, 3'b111, 1'b0};  // andi
      4'd10: {op, f3, f7t} = {7'b0010011, 3'b110, 1'b0};  // ori
      4'd11: {op, f3, f7t} = {7'b0010011, 3'b010, 1'b0};  // slti
      4'd12: {op, f3, f7t} = {7'b1101111, 3'b000, 1'b0};  // jal
      default: {op, f3, f7t} = {7'b0000000, 3'b000, 1'b0}; // bubble
    endcase

  maindec md (.op(op), .ResultSrc(ResultSrc), .MemWrite(MemWrite), .Branch(Branch), .ALUSrc(ALUSrc),
              .RegWrite(RegWrite), .Jump(Jump), .ImmSrc(ImmSrc), .ALUOp(ALUOp));
  aludec  ad (.opb5(op[5]), .funct3(f3), .funct7b5(f7), .ALUOp(ALUOp), .ALUControl(ALUControl));

  hex7seg h0 (.x({1'b0, ALUControl}), .seg(HEX0));
  hex7seg h1 (.x({2'b0, ALUOp}),      .seg(HEX1));
  hex7seg h2 (.x({3'b0, f7}),         .seg(HEX2));
  hex7seg h3 (.x({1'b0, f3}),         .seg(HEX3));
  hex7seg h4 (.x(op[3:0]),            .seg(HEX4));
  hex7seg h5 (.x({1'b0, op[6:4]}),    .seg(HEX5));
  hex7seg h6 (.x(SW[3:0]),            .seg(HEX6));
  assign HEX7 = 7'h7F;                                   // off (instruction number fits in one hex digit)

  assign LEDR = {8'b0, RegWrite, ImmSrc, ALUSrc, MemWrite, ResultSrc, Branch, Jump, 1'b0};
  assign LEDG = {4'b0, ALUOp, ALUControl};
endmodule
