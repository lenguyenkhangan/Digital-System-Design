`timescale 1ns/1ps
// top_basys3: Digilent Basys 3 (Artix-7 XC7A35T, 100 MHz) top level of the DSD pipelined RISC-V labs
// Select the design by leaving exactly ONE of the following lines active:
`define LAB17                    // LAB0, LAB1, LAB2, LAB3, LAB5 or LAB17
//
//   LAB17 (the processor): btnC reset, btnU step, sw15 run, sw7..5 sel, sw4..0 addr,
//     sw8 = show the upper 16 bits; led0 StallF/StallD, led1 FlushD, led2 FlushE,
//     led4..3 ForwardBE, led6..5 ForwardAE, led8 MemWrite, led14 CPU clock, led15 done
//   LAB0..LAB5 (demos of lab_demos.v): sw9..0 inputs, led9..0 and the four digits outputs
module top_basys3 (input         clk,
                   input         btnC, btnU,
                   input  [15:0] sw,
                   output [15:0] led,
                   output [6:0]  seg,
                   output        dp,
                   output reg [3:0] an);
  wire [15:0] half;                               // the 16 bits shown on the four digits
  reg  [16:0] refresh = 0;
  reg  [3:0]  digit;
`ifdef LAB17
  wire [31:0] value;
  wire [6:0]  hz;
  wire        mw, done, cclk;
  cpu_board #(.DIV(24), .DB(20), .MEMFILE("riscvtest64.txt"))
    board (clk, btnC, btnU, sw[15], sw[7:5], sw[4:0], value, hz, mw, done, cclk);
  assign half = sw[8] ? value[31:16] : value[15:0];
  assign led  = {done, cclk, 5'b0, mw, 1'b0, hz[6:5], hz[4:3], hz[2], hz[1], hz[0]};
`else
  wire [9:0] leds;
  wire       reset, step;
  debounce #(20) dbr (clk, btnC, reset);
  debounce #(20) dbs (clk, btnU, step);
 `ifdef LAB0
  lab0_demo d (sw[9:0], half, leds);
 `elsif LAB1
  lab1_demo d (step, reset, sw[9:0], half, leds);
 `elsif LAB2
  lab2_demo d (sw[9:0], half, leds);
 `elsif LAB3
  lab3_demo d (sw[9:0], half, leds);
 `else
  lab5_demo d (sw[9:0], half, leds);
 `endif
  assign led = {6'b0, leds};
`endif
  always @(posedge clk) refresh <= refresh + 1'b1;
  always @(*)
    case (refresh[16:15])                         // scan the four digits, active-low anodes
      2'd0: begin an = 4'b1110; digit = half[3:0];   end
      2'd1: begin an = 4'b1101; digit = half[7:4];   end
      2'd2: begin an = 4'b1011; digit = half[11:8];  end
      default: begin an = 4'b0111; digit = half[15:12]; end
    endcase
  hex7seg h (digit, seg);
  assign dp = 1'b1;
endmodule
