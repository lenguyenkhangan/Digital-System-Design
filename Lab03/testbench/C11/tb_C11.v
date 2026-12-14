// Testbench for exercise C11 (shl4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C11;
  reg  [1:0] sh;
  reg  [3:0] a;
  wire [3:0] y;
  integer i, errors;
  shl4_gl dut (.sh(sh), .a(a), .y(y));

  task show; begin
    $display("%6t  %b  %b  |  %b", $time, sh, a, y);
  end endtask

  initial begin
    $dumpfile("tb_C11.vcd"); $dumpvars(0, tb_C11);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C11");   // TODO: personalize
    $display("  time  sh  a  |  y");
    sh = 2'd0; a = 4'd11; #10; show;
    sh = 2'd1; a = 4'd11; #10; show;
    sh = 2'd2; a = 4'd11; #10; show;
    sh = 2'd3; a = 4'd11; #10; show;
    sh = 2'd0; a = 4'd1; #10; show;
    sh = 2'd1; a = 4'd1; #10; show;
    sh = 2'd2; a = 4'd1; #10; show;
    sh = 2'd3; a = 4'd1; #10; show;
    sh = 2'd0; a = 4'd15; #10; show;
    sh = 2'd1; a = 4'd15; #10; show;
    sh = 2'd2; a = 4'd15; #10; show;
    sh = 2'd3; a = 4'd15; #10; show;
    sh = 2'd0; a = 4'd6; #10; show;
    sh = 2'd1; a = 4'd6; #10; show;
    sh = 2'd2; a = 4'd6; #10; show;
    sh = 2'd3; a = 4'd6; #10; show;
    $finish;
  end
endmodule
