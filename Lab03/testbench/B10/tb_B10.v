// Testbench for exercise B10 (mult4x4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B10;
  reg  [3:0] a;
  reg  [3:0] b;
  wire [7:0] p;
  integer i, errors;
  mult4x4_gl dut (.a(a), .b(b), .p(p));

  task show; begin
    $display("%6t  %0d  %0d  |  %0d", $time, a, b, p);
  end endtask

  initial begin
    $dumpfile("tb_B10.vcd"); $dumpvars(0, tb_B10);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B10");   // TODO: personalize
    $display("  time  a  b  |  p");
    a = 4'd0; b = 4'd0; #10; show;
    a = 4'd1; b = 4'd1; #10; show;
    a = 4'd2; b = 4'd3; #10; show;
    a = 4'd3; b = 4'd5; #10; show;
    a = 4'd7; b = 4'd7; #10; show;
    a = 4'd9; b = 4'd9; #10; show;
    a = 4'd15; b = 4'd1; #10; show;
    a = 4'd1; b = 4'd15; #10; show;
    a = 4'd15; b = 4'd15; #10; show;
    a = 4'd12; b = 4'd11; #10; show;
    a = 4'd8; b = 4'd8; #10; show;
    a = 4'd10; b = 4'd13; #10; show;
    a = 4'd6; b = 4'd14; #10; show;
    a = 4'd5; b = 4'd0; #10; show;
    a = 4'd4; b = 4'd15; #10; show;
    a = 4'd13; b = 4'd13; #10; show;
    $finish;
  end
endmodule
