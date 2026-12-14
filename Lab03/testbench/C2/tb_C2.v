// Testbench for exercise C2 (mux4_top) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C2;
  reg  [1:0] s;
  reg  [3:0] d;
  wire y_gate;
  wire y_tree;
  integer i, errors;
  mux4_top dut (.s(s), .d(d), .y_gate(y_gate), .y_tree(y_tree));

  task show; begin
    $display("%6t  %b  %b  |  %b  %b", $time, s, d, y_gate, y_tree);
  end endtask

  initial begin
    $dumpfile("tb_C2.vcd"); $dumpvars(0, tb_C2);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C2");   // TODO: personalize
    $display("  time  s  d  |  y_gate  y_tree");
    s = 2'd0; d = 4'd0; #10; show;
    s = 2'd0; d = 4'd15; #10; show;
    s = 2'd0; d = 4'd1; #10; show;
    s = 2'd0; d = 4'd14; #10; show;
    s = 2'd1; d = 4'd0; #10; show;
    s = 2'd1; d = 4'd15; #10; show;
    s = 2'd1; d = 4'd2; #10; show;
    s = 2'd1; d = 4'd13; #10; show;
    s = 2'd2; d = 4'd0; #10; show;
    s = 2'd2; d = 4'd15; #10; show;
    s = 2'd2; d = 4'd4; #10; show;
    s = 2'd2; d = 4'd11; #10; show;
    s = 2'd3; d = 4'd0; #10; show;
    s = 2'd3; d = 4'd15; #10; show;
    s = 2'd3; d = 4'd8; #10; show;
    s = 2'd3; d = 4'd7; #10; show;
    $finish;
  end
endmodule
