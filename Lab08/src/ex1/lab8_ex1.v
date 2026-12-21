`timescale 1ns/1ps
// lab8_ex1: Lab 8 - Lab Exercise 1 (pipeline registers) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as lab1_demo (code/fpga/lab_demos.v), re-mapped to the DE2 pins:
//   SW[7:0] = d  (the manual uses SW5..0; the DE2 has enough switches for the 8-bit values of Table H1.1)
//   SW[8]   = en, SW[9] = clear
//   KEY[0]  = reset (asynchronous), KEY[1] = STEP (one rising clock edge per press); keys are active low
//   HEX3..HEX2 = d, HEX1..HEX0 = flopenrc q      (as the manual)
//   LEDR[7:0]  = floprc q, LEDR[9] = en, LEDR[8] = clear   (as the manual)
//   Extra, so that a whole row of Table H1.1 can be read at once:
//     HEX7..HEX6 = flopr q, HEX5..HEX4 = floprc q, LEDG[7:0] = flopenr q, LEDG[8] = STEP pressed
module lab8_ex1 #(parameter DB = 19)            // debounce: 2^19 clocks at 50 MHz = about 10 ms
                (input         CLOCK_50,
                 input  [3:0]  KEY,
                 input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire       reset, step;
  wire [7:0] d = SW[7:0];
  wire       en = SW[8], clear = SW[9];
  wire [7:0] q_r, q_en, q_rc, q_enc;

  debounce #(DB) dbr (.clk(CLOCK_50), .btn(~KEY[0]), .q(reset));
  debounce #(DB) dbs (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  // the four register types of the lecture, all clocked by the STEP button
  flopr    #(8) r_r   (.clk(step), .reset(reset),                            .d(d), .q(q_r));
  flopenr  #(8) r_en  (.clk(step), .reset(reset), .en(en),                   .d(d), .q(q_en));
  floprc   #(8) r_rc  (.clk(step), .reset(reset), .clear(clear),             .d(d), .q(q_rc));
  flopenrc #(8) r_enc (.clk(step), .reset(reset), .clear(clear), .en(en),    .d(d), .q(q_enc));

  hex7seg h0 (.x(q_enc[3:0]), .seg(HEX0));
  hex7seg h1 (.x(q_enc[7:4]), .seg(HEX1));
  hex7seg h2 (.x(d[3:0]),     .seg(HEX2));
  hex7seg h3 (.x(d[7:4]),     .seg(HEX3));
  hex7seg h4 (.x(q_rc[3:0]),  .seg(HEX4));
  hex7seg h5 (.x(q_rc[7:4]),  .seg(HEX5));
  hex7seg h6 (.x(q_r[3:0]),   .seg(HEX6));
  hex7seg h7 (.x(q_r[7:4]),   .seg(HEX7));

  assign LEDR = {8'b0, en, clear, q_rc};
  assign LEDG = {step, q_en};
endmodule
