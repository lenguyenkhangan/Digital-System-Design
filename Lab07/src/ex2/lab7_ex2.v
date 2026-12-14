// lab7_ex2: Lab 7 - Lab Exercise 2 (mux2, mux3, adder, sl2, signext, eqcmp) on the DE2 kit
//   Same function as lab_demos LAB = 2, re-mapped to the DE2 pins:
//   SW[3:0] = a, SW[7:4] = b (4-bit unsigned), SW[9:8] = s of mux3 (00 a, 01 b, 10/11 a + b)
//   HEX3 HEX2 HEX1 HEX0 = b  a  y[7:4]  y[3:0]     (y = mux3 output)
//   LEDR[9] = eqcmp(a, b), LEDR[4:0] = y[4:0]
//   Extra: HEX7..HEX4 = lower 16 bits of PCBranch = PCPlus4 + (signext(imm) << 2)
//          with PCPlus4 = 0x1C and imm = SW[17:10] as an 8-bit two's-complement number
module lab7_ex2 (input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  // ---- manual part (LAB = 2) ----
  wire [31:0] a = {28'b0, SW[3:0]};
  wire [31:0] b = {28'b0, SW[7:4]};
  wire [31:0] s, y;
  wire        eq;
  adder add (a, b, s);
  mux3 #(32) m (a, b, s, SW[9:8], y);
  eqcmp cmp (a, b, eq);

  // ---- extra: branch target as in the Decode stage ----
  wire [15:0] imm = {{8{SW[17]}}, SW[17:10]};   // 8-bit signed offset, SW17 = sign bit
  wire [31:0] signimm, shifted, pcbranch;
  signext se (imm, signimm);
  sl2     sh (signimm, shifted);
  adder   ab (32'h0000001C, shifted, pcbranch);

  assign LEDR = {8'b0, eq, 4'b0, y[4:0]};
  assign LEDG = 9'b0;

  hex7seg h0 (y[3:0],          HEX0);
  hex7seg h1 (y[7:4],          HEX1);
  hex7seg h2 (SW[3:0],         HEX2);   // a
  hex7seg h3 (SW[7:4],         HEX3);   // b
  hex7seg h4 (pcbranch[3:0],   HEX4);
  hex7seg h5 (pcbranch[7:4],   HEX5);
  hex7seg h6 (pcbranch[11:8],  HEX6);
  hex7seg h7 (pcbranch[15:12], HEX7);
endmodule
