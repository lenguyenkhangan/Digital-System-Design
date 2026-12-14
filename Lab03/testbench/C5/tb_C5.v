// Testbench for exercise C5 (demux4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C5;
  reg  d;
  reg  [1:0] s;
  wire [3:0] y;
  integer i, errors;
  demux4_gl dut (.d(d), .s(s), .y(y));

  task show; begin
    $display("%6t  %b  %b  |  %b", $time, d, s, y);
  end endtask

  initial begin
    $dumpfile("tb_C5.vcd"); $dumpvars(0, tb_C5);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C5");   // TODO: personalize
    $display("  time  d  s  |  y");
    for (i = 0; i < 8; i = i + 1) begin
      {d, s} = i; #10; show;
    end
    $finish;
  end
endmodule
