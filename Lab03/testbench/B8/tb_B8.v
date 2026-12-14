// Testbench for exercise B8 (cmp4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B8;
  reg  [3:0] a;
  reg  [3:0] b;
  wire lt;
  wire eq;
  wire gt;
  integer i, errors;
  cmp4_gl dut (.a(a), .b(b), .lt(lt), .eq(eq), .gt(gt));

  task show; begin
    $display("%6t  %0d  %0d  |  %b  %b  %b", $time, a, b, lt, eq, gt);
  end endtask

  initial begin
    $dumpfile("tb_B8.vcd"); $dumpvars(0, tb_B8);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B8");   // TODO: personalize
    $display("  time  a  b  |  lt  eq  gt");
    a = 4'd0; b = 4'd0; #10; show;
    a = 4'd3; b = 4'd5; #10; show;
    a = 4'd5; b = 4'd3; #10; show;
    a = 4'd9; b = 4'd9; #10; show;
    a = 4'd8; b = 4'd7; #10; show;
    a = 4'd7; b = 4'd8; #10; show;
    a = 4'd15; b = 4'd14; #10; show;
    a = 4'd14; b = 4'd15; #10; show;
    a = 4'd1; b = 4'd0; #10; show;
    a = 4'd0; b = 4'd1; #10; show;
    a = 4'd12; b = 4'd12; #10; show;
    a = 4'd10; b = 4'd6; #10; show;
    a = 4'd6; b = 4'd10; #10; show;
    a = 4'd15; b = 4'd15; #10; show;
    a = 4'd4; b = 4'd12; #10; show;
    a = 4'd13; b = 4'd2; #10; show;
    $finish;
  end
endmodule
