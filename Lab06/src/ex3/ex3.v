// ex3.v - Lab Exercise 3 on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Top-level entity = ex3
//   LAB = 3: 4-bit ALU calculator
//     a = SW[3:0] (signed), b = SW[7:4] (signed), both sign-extended to 32 bits
//     SW[9:8] = op: 00 add, 01 sub, 10 or, 11 slt
//     result[15:0] -> HEX3..HEX0,  Zero -> LEDR[9]

// ---------------------------------------------------------------- top level
module ex3 (input         CLOCK_50,
            input  [3:0]  KEY,
            input  [17:0] SW,
            output [17:0] LEDR,
            output [8:0]  LEDG,
            output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire        rst, step;
  wire [15:0] hex;
  wire [9:0]  led;

  debounce #(.N(19)) d1 (.clk(CLOCK_50), .btn(~KEY[0]), .q(rst));    // keys are active low (not used in LAB 3)
  debounce #(.N(19)) d2 (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  lab_demos #(.LAB(3)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
                             .sw(SW[9:0]), .led(led), .hex(hex));

  assign LEDR = {8'b0, led};
  assign LEDG = 9'b0;

  hex7seg h0 (.x(hex[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(hex[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(hex[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(hex[15:12]), .seg(HEX3));
  assign HEX4 = 7'b1111111;
  assign HEX5 = 7'b1111111;
  assign HEX6 = 7'b1111111;
  assign HEX7 = 7'b1111111;
endmodule

// ---------------------------------------------------------------- lab_demos (LAB = 3 only)
module lab_demos #(parameter LAB = 3)
                 (input         clk,
                  input         btn_reset, btn_step,
                  input  [9:0]  sw,
                  output [9:0]  led,
                  output [15:0] hex);
  wire [31:0] a = {{28{sw[3]}}, sw[3:0]};   // sign-extend 4-bit signed a -> 32-bit
  wire [31:0] b = {{28{sw[7]}}, sw[7:4]};   // sign-extend 4-bit signed b -> 32-bit
  reg  [2:0]  aluctl;
  wire [31:0] result;
  wire        zero;

  always @(*)
    case (sw[9:8])
      2'b00: aluctl = 3'b010;               // add
      2'b01: aluctl = 3'b110;               // sub
      2'b10: aluctl = 3'b001;               // or
      2'b11: aluctl = 3'b111;               // slt
    endcase

  alu u_alu (.a(a), .b(b), .alucontrol(aluctl), .result(result), .zero(zero));

  assign led = {zero, 9'b0};                // LEDR[9] = Zero flag
  assign hex = result[15:0];                // HEX3..HEX0 = lower 16 bits of result
endmodule

// ---------------------------------------------------------------- alu (src/alu.v)
module alu (input      [31:0] a, b,
            input      [2:0]  alucontrol,
            output reg [31:0] result,
            output            zero);
  wire [31:0] bb  = alucontrol[2] ? ~b : b;          // invert b for sub, slt
  wire [31:0] sum = a + bb + {31'b0, alucontrol[2]}; // a + ~b + 1 = a - b
  wire        ovf = (a[31] ^ b[31]) & (a[31] ^ sum[31]); // overflow of a - b

  always @(*)
    case (alucontrol[1:0])
      2'b00: result = a & bb;
      2'b01: result = a | bb;
      2'b10: result = sum;
      2'b11: result = {31'b0, sum[31] ^ ovf};        // signed slt, overflow-corrected
    endcase

  assign zero = (result == 32'b0);
endmodule

// ---------------------------------------------------------------- hex7seg
module hex7seg (input      [3:0] x,
                output reg [6:0] seg);
  always @(*)
    case (x)
      4'h0: seg = 7'b1000000;  4'h1: seg = 7'b1111001;
      4'h2: seg = 7'b0100100;  4'h3: seg = 7'b0110000;
      4'h4: seg = 7'b0011001;  4'h5: seg = 7'b0010010;
      4'h6: seg = 7'b0000010;  4'h7: seg = 7'b1111000;
      4'h8: seg = 7'b0000000;  4'h9: seg = 7'b0010000;
      4'hA: seg = 7'b0001000;  4'hB: seg = 7'b0000011;
      4'hC: seg = 7'b1000110;  4'hD: seg = 7'b0100001;
      4'hE: seg = 7'b0000110;  default: seg = 7'b0001110;
    endcase
endmodule

// ---------------------------------------------------------------- debounce
module debounce #(parameter N = 19)
                (input  clk, btn,
                 output reg q = 0);
  reg [1:0]   sync = 0;
  reg [N-1:0] cnt  = 0;
  always @(posedge clk) begin
    sync <= {sync[0], btn};
    if (sync[1] == q) cnt <= 0;
    else begin
      cnt <= cnt + 1'b1;
      if (&cnt) q <= sync[1];
    end
  end
endmodule