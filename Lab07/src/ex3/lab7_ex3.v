// lab7_ex3: Lab 7 - Lab Exercise 3 (ALU) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as lab_demos LAB = 3, re-mapped to the DE2 pins:
//   SW[3:0] = a, SW[7:4] = b : 4-bit SIGNED operands, sign-extended to 32 bits
//   SW[9:8] = function: 00 add, 01 sub, 10 and, 11 slt
//   HEX3..HEX0 = y[15:0], LEDR[9] = zero, LEDR[3:0] = y[3:0]
//   Extra: HEX4 = a, HEX5 = b (switch values), LEDG[2:0] = ALU control F
module lab7_ex3 (input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  reg  [2:0]  ctl;
  wire [31:0] a = {{28{SW[3]}}, SW[3:0]};
  wire [31:0] b = {{28{SW[7]}}, SW[7:4]};
  wire [31:0] y;
  wire        zero;

  always @(*)
    case (SW[9:8])
      2'b00:   ctl = 3'b010;   // add
      2'b01:   ctl = 3'b110;   // sub
      2'b10:   ctl = 3'b000;   // and
      default: ctl = 3'b111;   // slt
    endcase

  alu u (a, b, ctl, y, zero);

  assign LEDR = {8'b0, zero, 5'b0, y[3:0]};
  assign LEDG = {6'b0, ctl};

  hex7seg h0 (y[3:0],   HEX0);
  hex7seg h1 (y[7:4],   HEX1);
  hex7seg h2 (y[11:8],  HEX2);
  hex7seg h3 (y[15:12], HEX3);
  hex7seg h4 (SW[3:0],  HEX4);   // a
  hex7seg h5 (SW[7:4],  HEX5);   // b
  assign HEX6 = 7'b1111111;      // off
  assign HEX7 = 7'b1111111;
endmodule
