`timescale 1ns/1ps
// lab8_ex0: Lab 8 - Lab Exercise 0 (switches to LEDs and digits) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as top_de10lite.v with `define LAB0, re-mapped to the DE2 pins:
//   SW[9:0]    = input value
//   LEDR[9:0]  = SW[9:0] (each switch lights its LED)
//   HEX3..HEX0 = SW[9:0] in hexadecimal (SW3..0 = 1010 -> 000A); HEX7..HEX4 off
module lab8_ex0 (input         CLOCK_50,
                 input  [3:0]  KEY,
                 input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [15:0] value;
  wire [9:0]  leds;

  lab0_demo DUT (.sw(SW[9:0]), .value(value), .leds(leds));

  // hex7seg is active low (bit 0 = a ... bit 6 = g), as the DE2 digits
  hex7seg h0 (.x(value[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(value[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(value[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(value[15:12]), .seg(HEX3));
  assign HEX4 = 7'h7F;  assign HEX5 = 7'h7F;  assign HEX6 = 7'h7F;  assign HEX7 = 7'h7F;

  assign LEDR = {8'b0, leds};
  assign LEDG = 9'b0;
endmodule
