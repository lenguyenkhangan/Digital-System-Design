// Testbench for exercise C10 (gray_top) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C10;
  reg  [3:0] b;
  wire [3:0] g;
  wire [3:0] b_back;
  integer i, errors;
  gray_top dut (.b(b), .g(g), .b_back(b_back));

  task show; begin
    $display("%6t  %b(%0d)  |  %b  %b", $time, b, b, g, b_back);
  end endtask

  initial begin
    $dumpfile("tb_C10.vcd"); $dumpvars(0, tb_C10);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C10");   // TODO: personalize
    $display("  time  b  |  g  b_back");
    for (i = 0; i < 16; i = i + 1) begin
      {b} = i; #10; show;
    end
    $finish;
  end
endmodule
