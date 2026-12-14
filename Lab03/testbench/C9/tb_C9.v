// Testbench for exercise C9 (seg7_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C9;
  reg  [3:0] bcd;
  wire [6:0] hex;
  integer i, errors;
  seg7_gl dut (.bcd(bcd), .hex(hex));

  task show; begin
    $display("%6t  %0d  |  %b", $time, bcd, hex);
  end endtask

  initial begin
    $dumpfile("tb_C9.vcd"); $dumpvars(0, tb_C9);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C9");   // TODO: personalize
    $display("  time  bcd  |  hex");
    bcd = 4'd0; #10; show;
    bcd = 4'd1; #10; show;
    bcd = 4'd2; #10; show;
    bcd = 4'd3; #10; show;
    bcd = 4'd4; #10; show;
    bcd = 4'd5; #10; show;
    bcd = 4'd6; #10; show;
    bcd = 4'd7; #10; show;
    bcd = 4'd8; #10; show;
    bcd = 4'd9; #10; show;
    $finish;
  end
endmodule
