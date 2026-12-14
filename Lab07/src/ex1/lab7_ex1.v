// lab7_ex1: Lab 7 - Lab Exercise 1 (pipeline registers) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same function as top_de10lite_lab with LAB = 1, re-mapped to the DE2 pins:
//   SW[7:0] = d, SW[8] = en, SW[9] = clear
//   KEY[0]  = reset (async), KEY[1] = STEP (one rising clock edge per press)
//   HEX1..HEX0 = q (flopenrc), HEX3..HEX2 = d (for convenience)
//   LEDR[7:0] = q, LEDR[8] = en, LEDR[9] = clear
//   Extra (so a whole row of Table 1.3 can be read at once):
//     HEX7-6 = flopr q, HEX5-4 = floprc q, LEDG[7:0] = flopenr q
module lab7_ex1 (input         CLOCK_50,
                 input  [3:0]  KEY,
                 input  [17:0] SW,
                 output [17:0] LEDR,
                 output [8:0]  LEDG,
                 output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire       rst, step;
  wire [7:0] d = SW[7:0];
  wire       en = SW[8], clear = SW[9];
  wire [7:0] q_r, q_en, q_rc, q_enc;

  // keys are active low; 2^19 clocks at 50 MHz = about 10 ms debounce
  debounce #(19) d1 (CLOCK_50, ~KEY[0], rst);
  debounce #(19) d2 (CLOCK_50, ~KEY[1], step);

  // the four register types, clocked by the STEP button (manual: LAB = 1 uses flopenrc)
  flopenrc #(8) r_enc (step, rst, en, clear, d, q_enc);   // main exercise
  flopr    #(8) r_r   (step, rst,            d, q_r);     // extra: whole row of Table 1.3
  flopenr  #(8) r_en  (step, rst, en,        d, q_en);
  floprc   #(8) r_rc  (step, rst,     clear, d, q_rc);

  assign LEDR = {8'b0, clear, en, q_enc};
  assign LEDG = {1'b0, q_en};

  hex7seg h0 (q_enc[3:0], HEX0);       // flopenrc q
  hex7seg h1 (q_enc[7:4], HEX1);
  hex7seg h2 (d[3:0],     HEX2);       // d
  hex7seg h3 (d[7:4],     HEX3);
  hex7seg h4 (q_rc[3:0],  HEX4);       // floprc q
  hex7seg h5 (q_rc[7:4],  HEX5);
  hex7seg h6 (q_r[3:0],   HEX6);       // flopr q
  hex7seg h7 (q_r[7:4],   HEX7);
endmodule
