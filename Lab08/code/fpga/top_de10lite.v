`timescale 1ns/1ps
// top_de10lite: Terasic DE10-Lite (MAX 10 10M50DAF484C7G, 50 MHz) top level of the DSD pipelined RISC-V labs
// Select the design by leaving exactly ONE of the following lines active:
`define LAB17                    // LAB0, LAB1, LAB2, LAB3, LAB5 or LAB17
//
//   LAB17 (the processor): KEY0 reset, KEY1 step (keys are active low), SW9 run, SW7..5 sel,
//     SW4..0 addr, SW8 = show the upper 16 bits on HEX3..HEX0; HEX5 = sel, HEX4 = {ForwardAE, ForwardBE};
//     LEDR0 StallF/StallD, LEDR1 FlushD, LEDR2 FlushE, LEDR7 CPU clock, LEDR8 MemWrite, LEDR9 done
//   LAB0..LAB5 (demos of lab_demos.v): SW9..0 inputs, LEDR9..0 and HEX3..HEX0 outputs
module top_de10lite (input        MAX10_CLK1_50,
                     input  [1:0] KEY,
                     input  [9:0] SW,
                     output [9:0] LEDR,
                     output [7:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5);
  wire [15:0] half;
  wire [6:0]  s0, s1, s2, s3, s4, s5;
  wire [3:0]  d4, d5;
`ifdef LAB17
  wire [31:0] value;
  wire [6:0]  hz;
  wire        mw, done, cclk;
  cpu_board #(.DIV(23), .DB(19), .MEMFILE("riscvtest64.txt"))
    board (MAX10_CLK1_50, ~KEY[0], ~KEY[1], SW[9], SW[7:5], SW[4:0], value, hz, mw, done, cclk);
  assign half = SW[8] ? value[31:16] : value[15:0];
  assign d4   = hz[6:3];
  assign d5   = {1'b0, SW[7:5]};
  assign LEDR = {done, mw, cclk, 4'b0, hz[2], hz[1], hz[0]};
`else
  wire [9:0] leds;
  wire       reset, step;
  debounce #(19) dbr (MAX10_CLK1_50, ~KEY[0], reset);
  debounce #(19) dbs (MAX10_CLK1_50, ~KEY[1], step);
 `ifdef LAB0
  lab0_demo d (SW, half, leds);
 `elsif LAB1
  lab1_demo d (step, reset, SW, half, leds);
 `elsif LAB2
  lab2_demo d (SW, half, leds);
 `elsif LAB3
  lab3_demo d (SW, half, leds);
 `else
  lab5_demo d (SW, half, leds);
 `endif
  assign d4 = 4'h0; assign d5 = 4'h0;
  assign LEDR = leds;
`endif
  hex7seg h0 (half[3:0], s0);
  hex7seg h1 (half[7:4], s1);
  hex7seg h2 (half[11:8], s2);
  hex7seg h3 (half[15:12], s3);
  hex7seg h4 (d4, s4);
  hex7seg h5 (d5, s5);
  assign HEX0 = {1'b1, s0};  assign HEX1 = {1'b1, s1};  assign HEX2 = {1'b1, s2};
  assign HEX3 = {1'b1, s3};  assign HEX4 = {1'b1, s4};  assign HEX5 = {1'b1, s5};
endmodule
