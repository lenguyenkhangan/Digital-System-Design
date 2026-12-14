// Testbench for exercise C6b (dec3to8_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C6b;
  reg  en;
  reg  [2:0] a;
  wire [7:0] y;
  integer i, errors;
  dec3to8_gl dut (.en(en), .a(a), .y(y));

  task show; begin
    $display("%6t  %b  %b  |  %b", $time, en, a, y);
  end endtask

  initial begin
    $dumpfile("tb_C6b.vcd"); $dumpvars(0, tb_C6b);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C6b");   // TODO: personalize
    $display("  time  en  a  |  y");
    for (i = 0; i < 16; i = i + 1) begin
      {en, a} = i; #10; show;
    end
    $finish;
  end
endmodule
