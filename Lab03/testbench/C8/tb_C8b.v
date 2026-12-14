// Testbench for exercise C8b (pri4to2_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C8b;
  reg  [3:0] d;
  wire [1:0] y;
  wire v;
  integer i, errors;
  pri4to2_gl dut (.d(d), .y(y), .v(v));

  task show; begin
    $display("%6t  %b  |  %b  %b", $time, d, y, v);
  end endtask

  initial begin
    $dumpfile("tb_C8b.vcd"); $dumpvars(0, tb_C8b);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C8b");   // TODO: personalize
    $display("  time  d  |  y  v");
    for (i = 0; i < 16; i = i + 1) begin
      {d} = i; #10; show;
    end
    $finish;
  end
endmodule
