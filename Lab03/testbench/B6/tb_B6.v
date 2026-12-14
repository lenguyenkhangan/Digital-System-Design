// Testbench for exercise B6 (addsub4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B6;
  reg  [3:0] a;
  reg  [3:0] b;
  reg  m;
  wire [3:0] s;
  wire cout;
  wire v;
  integer i, errors;
  addsub4_gl dut (.a(a), .b(b), .m(m), .s(s), .cout(cout), .v(v));

  task show; begin
    $display("%6t  %0d  %0d  %b  |  %0d  %b  %b", $time, a, b, m, s, cout, v);
  end endtask

  initial begin
    $dumpfile("tb_B6.vcd"); $dumpvars(0, tb_B6);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B6");   // TODO: personalize
    $display("  time  a  b  m  |  s  cout  v");
    a = 4'd5; b = 4'd3; m = 1'd0; #10; show;
    a = 4'd5; b = 4'd3; m = 1'd1; #10; show;
    a = 4'd3; b = 4'd5; m = 1'd1; #10; show;
    a = 4'd7; b = 4'd1; m = 1'd0; #10; show;
    a = 4'd7; b = 4'd1; m = 1'd1; #10; show;
    a = 4'd8; b = 4'd1; m = 1'd1; #10; show;
    a = 4'd4; b = 4'd4; m = 1'd1; #10; show;
    a = 4'd0; b = 4'd1; m = 1'd1; #10; show;
    a = 4'd6; b = 4'd7; m = 1'd0; #10; show;
    a = 4'd15; b = 4'd1; m = 1'd0; #10; show;
    a = 4'd2; b = 4'd2; m = 1'd0; #10; show;
    a = 4'd9; b = 4'd6; m = 1'd1; #10; show;
    a = 4'd12; b = 4'd4; m = 1'd1; #10; show;
    a = 4'd8; b = 4'd8; m = 1'd0; #10; show;
    a = 4'd7; b = 4'd9; m = 1'd1; #10; show;
    a = 4'd1; b = 4'd15; m = 1'd0; #10; show;
    $finish;
  end
endmodule
