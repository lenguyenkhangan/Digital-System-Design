// tb_lab7_ex13: simulation of the DE2 top level before programming the kit.
//   KEY are active low. STEP (KEY1) is pressed 26 times; after each press the testbench
//   decodes HEX7..HEX0 back to hex digits (sel = 000 PCF, then 001 InstrD) and prints the LEDs,
//   i.e. exactly what you should see on the board (Table 13.3).
`timescale 1ns/1ps
module tb_lab7_ex13;
  reg         clk = 0;
  reg  [3:0]  KEY = 4'b1111;
  reg  [17:0] SW  = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer     n, i, errors = 0;
  reg  [31:0] pc, ins;

  lab7_ex13 #(.DIV(4), .DB(2)) dut(clk, KEY, SW, LEDR, LEDG, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  always #10 clk = ~clk;                                   // 50 MHz

  function [3:0] dec(input [6:0] s);                       // seven segments (active low) -> digit
    case (s)
      7'b1000000: dec = 4'h0; 7'b1111001: dec = 4'h1; 7'b0100100: dec = 4'h2; 7'b0110000: dec = 4'h3;
      7'b0011001: dec = 4'h4; 7'b0010010: dec = 4'h5; 7'b0000010: dec = 4'h6; 7'b1111000: dec = 4'h7;
      7'b0000000: dec = 4'h8; 7'b0010000: dec = 4'h9; 7'b0001000: dec = 4'hA; 7'b0000011: dec = 4'hB;
      7'b1000110: dec = 4'hC; 7'b0100001: dec = 4'hD; 7'b0000110: dec = 4'hE; default:    dec = 4'hF;
    endcase
  endfunction
  function [31:0] shown(input dummy);
    shown = {dec(HEX7), dec(HEX6), dec(HEX5), dec(HEX4), dec(HEX3), dec(HEX2), dec(HEX1), dec(HEX0)};
  endfunction
  task press; begin KEY[1] = 0; repeat (12) @(posedge clk); KEY[1] = 1; repeat (12) @(posedge clk); end endtask

  initial begin
    $dumpfile("sim/tb_lab7_ex13.vcd"); $dumpvars(0, tb_lab7_ex13);
    KEY[0] = 0; repeat (12) @(posedge clk); KEY[0] = 1; repeat (12) @(posedge clk);   // press reset
    $display("press | HEX (sel=000) HEX (sel=001) | LEDR0 StallD LEDR1 FlushE LEDR2 FlushD | LEDG3:2 FAE LEDG1:0 FBE | LEDR3 FwdD | LEDR8 MemWr LEDR9 done");
    for (n = 0; n <= 25; n = n + 1) begin
      SW[7:5] = 3'b000; #1 pc  = shown(0);
      SW[7:5] = 3'b001; #1 ins = shown(0);
      $display("%5d | %h      %h      |   %b      %b      %b    |    %b      %b    |   %b   |   %b   %b",
               n, pc, ins, LEDR[0], LEDR[1], LEDR[2], LEDG[3:2], LEDG[1:0], LEDR[3], LEDR[8], LEDR[9]);
      press;
    end
    SW[7:5] = 3'b011;                                       // registers $2..$7
    for (i = 2; i <= 7; i = i + 1) begin SW[4:0] = i; #1 $display("sel=011 addr=%0d : $%0d = %h", i, i, shown(0)); end
    SW[7:5] = 3'b100; SW[4:0] = 20; #1 $display("sel=100 addr=20 : Mem[80] = %h", shown(0));
    if (shown(0) !== 7) errors = errors + 1;
    SW[4:0] = 21; #1 $display("sel=100 addr=21 : Mem[84] = %h", shown(0));
    if (shown(0) !== 7) errors = errors + 1;
    SW[7:5] = 3'b101; #1 $display("sel=101        : cycles  = %h,  done LEDR9 = %b, LEDG8 = %b", shown(0), LEDR[9], LEDG[8]);
    SW[7:5] = 3'b011; SW[4:0] = 7; #1 if (shown(0) !== 7) errors = errors + 1;
    SW[4:0] = 2; #1 if (shown(0) !== 7) errors = errors + 1;
    if (!LEDR[9]) errors = errors + 1;
    if (errors == 0) $display("PASS tb_lab7_ex13"); else $display("FAIL tb_lab7_ex13 (%0d errors)", errors);
    $finish;
  end
endmodule
