`timescale 1ns/1ps
// lab8_ex17: Lab 8 - Lab Exercise 17, the pipelined RISC-V (riscvtest) on the DE2 kit (Cyclone II EP2C35F672C6)
//   Same wrapper cpu_board as the manual (code/fpga), re-mapped to the DE2:
//   KEY[0] = reset, KEY[1] = STEP (one CPU clock cycle per press)   (keys are active low)
//   SW[17] = run with the slow clock (50 MHz / 2^24 = about 3 Hz)
//   SW[7:5] = sel (display select), SW[4:0] = addr (register / memory word)
//     sel 000 PCF   001 InstrD   010 ALUResultM   011 x[addr]
//         100 Mem[addr*4]   101 cycle counter (presses)   110 ResultW   111 WriteDataM
//   HEX7..HEX0 = the whole 32-bit value (the DE2 has 8 digits: no upper/lower half switch needed)
//   LEDR[0] StallD (= StallF)  LEDR[1] FlushD  LEDR[2] FlushE        (as the manual)
//   LEDR[7] CPU clock          LEDR[8] MemWrite LEDR[9] done          (as the manual)
//   LEDR[17:16] = ForwardAE, LEDR[15:14] = ForwardBE                  (manual: HEX4)
//   LEDR[12:10] = sel (echo of SW[7:5])                               (manual: HEX5)
//   LEDG[7:6] = ForwardAE, LEDG[5:4] = ForwardBE, LEDG[8] = done      (copy on the green LEDs)
module lab8_ex17 (input         CLOCK_50,
                  input  [3:0]  KEY,
                  input  [17:0] SW,
                  output [17:0] LEDR,
                  output [8:0]  LEDG,
                  output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [31:0] value;
  wire [6:0]  hz;                      // {ForwardAE[1:0], ForwardBE[1:0], FlushE, FlushD, StallD}
  wire        mw, done, cclk;

  cpu_board #(.DIV(23), .DB(19), .MEMFILE("riscvtest64.txt"))
    board (.clk(CLOCK_50), .btn_reset(~KEY[0]), .btn_step(~KEY[1]), .run(SW[17]),
           .sel(SW[7:5]), .addr(SW[4:0]), .value(value), .hz(hz),
           .memwrite_led(mw), .done_led(done), .cpu_clk_led(cclk));

  hex7seg h0 (.x(value[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(value[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(value[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(value[15:12]), .seg(HEX3));
  hex7seg h4 (.x(value[19:16]), .seg(HEX4));
  hex7seg h5 (.x(value[23:20]), .seg(HEX5));
  hex7seg h6 (.x(value[27:24]), .seg(HEX6));
  hex7seg h7 (.x(value[31:28]), .seg(HEX7));

  assign LEDR = {hz[6:3], 1'b0, SW[7:5], done, mw, cclk, 4'b0, hz[2], hz[1], hz[0]};
  assign LEDG = {done, hz[6:3], 4'b0};
endmodule
