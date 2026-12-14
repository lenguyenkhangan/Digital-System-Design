// Testbench for exercise C6a (dec2to4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C6a;
  reg  en;
  reg  [1:0] a;
  wire [3:0] y;
  integer i, errors;
  dec2to4_gl dut (.en(en), .a(a), .y(y));

  task show; begin
    $display("%6t  %b  %b  |  %b", $time, en, a, y);
  end endtask

  initial begin
    $dumpfile("tb_C6a.vcd"); $dumpvars(0, tb_C6a);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C6a");   // TODO: personalize
    $display("  time  en  a  |  y");
    for (i = 0; i < 8; i = i + 1) begin
      {en, a} = i; #10; show;
    end
    $finish;
  end
endmodule
