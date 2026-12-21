`timescale 1ns/1ps
// lab0_demo.v - copied from code/fpga/lab_demos.v (board-independent part of Lab Exercise 0)
// Lab Exercise 0: switches to LEDs and to the digits
module lab0_demo (input [9:0] sw, output [15:0] value, output [9:0] leds);
  assign value = {6'b0, sw};
  assign leds  = sw;
endmodule
