// lab7_ex13: Lab 7, Lab Exercise 13 - the pipelined MIPS processor on the DE2 kit
//   (Cyclone II EP2C35F672C6, CLOCK_50 = 50 MHz). Same controls as the DE10-Lite top of the
//   manual, but the DE2 has 8 seven-segment digits, so the full 32-bit value is shown at once.
//
//   KEY[0]  = reset          KEY[1] = STEP (one CPU clock per press)   (keys are ACTIVE LOW)
//   SW[9]   = run (1 = slow automatic clock, about 3 Hz)
//   SW[7:5] = sel  000 PCF  001 InstrD  010 ALUOutM  011 $addr
//                  100 Mem[addr*4]  101 cycle counter  110 DataAdrM  111 WriteDataM
//   SW[4:0] = addr (register number, or word address of the data memory)
//   HEX7..HEX0 = selected 32-bit value
//   LEDR[0] = StallD   LEDR[1] = FlushE   LEDR[2] = FlushD   LEDR[3] = ForwardAD | ForwardBD
//   LEDR[7] = CPU clock   LEDR[8] = MemWrite   LEDR[9] = done (7 written to address 84)
//   LEDG[3:2] = ForwardAE   LEDG[1:0] = ForwardBE   LEDG[8] = done
module lab7_ex13 #(parameter DIV = 23,                  // 50 MHz / 2^24 = about 3 Hz
                   parameter DB  = 19,                  // 2^19 / 50 MHz = about 10 ms debounce
                   parameter MEMFILE = "mipstest.hex")
                  (input         CLOCK_50,
                   input  [3:0]  KEY,
                   input  [17:0] SW,
                   output [17:0] LEDR,
                   output [8:0]  LEDG,
                   output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [31:0] value;
  wire [7:0]  hz;                 // {ForwardAD|ForwardBD, ForwardBE, ForwardAE, FlushD, FlushE, StallD}
  wire        mw, done, cclk;

  cpu_board #(.DIV(DIV), .DB(DB), .MEMFILE(MEMFILE))
    board (CLOCK_50, ~KEY[0], ~KEY[1], SW[9], SW[7:5], SW[4:0], value, hz, mw, done, cclk);

  hex7seg h0 (value[3:0],   HEX0);
  hex7seg h1 (value[7:4],   HEX1);
  hex7seg h2 (value[11:8],  HEX2);
  hex7seg h3 (value[15:12], HEX3);
  hex7seg h4 (value[19:16], HEX4);
  hex7seg h5 (value[23:20], HEX5);
  hex7seg h6 (value[27:24], HEX6);
  hex7seg h7 (value[31:28], HEX7);

  assign LEDR = {8'b0, done, mw, cclk, 3'b0, hz[7], hz[2:0]};
  assign LEDG = {done, 4'b0, hz[4:3], hz[6:5]};
endmodule
