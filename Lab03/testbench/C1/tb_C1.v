// Testbench for exercise C1 (mux2x4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C1;
  reg  s;
  reg  [3:0] i0;
  reg  [3:0] i1;
  wire [3:0] y;
  integer i, errors;
  mux2x4_gl dut (.s(s), .i0(i0), .i1(i1), .y(y));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b", $time, s, i0, i1, y);
  end endtask

  initial begin
    $dumpfile("tb_C1.vcd"); $dumpvars(0, tb_C1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C1");   // TODO: personalize
    $display("  time  s  i0  i1  |  y");
    s = 1'd0; i0 = 4'd10; i1 = 4'd5; #10; show;
    s = 1'd1; i0 = 4'd10; i1 = 4'd5; #10; show;
    s = 1'd0; i0 = 4'd15; i1 = 4'd0; #10; show;
    s = 1'd1; i0 = 4'd15; i1 = 4'd0; #10; show;
    s = 1'd0; i0 = 4'd3; i1 = 4'd12; #10; show;
    s = 1'd1; i0 = 4'd3; i1 = 4'd12; #10; show;
    s = 1'd0; i0 = 4'd9; i1 = 4'd6; #10; show;
    s = 1'd1; i0 = 4'd9; i1 = 4'd6; #10; show;
    $finish;
  end
endmodule
