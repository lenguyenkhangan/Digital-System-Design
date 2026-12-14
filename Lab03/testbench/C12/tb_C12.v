// Testbench for exercise C12 (alu4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C12;
  reg  [1:0] op;
  reg  [3:0] a;
  reg  [3:0] b;
  wire [3:0] y;
  wire cout;
  wire v;
  wire zero;
  integer i, errors;
  alu4_gl dut (.op(op), .a(a), .b(b), .y(y), .cout(cout), .v(v), .zero(zero));

  task show; begin
    $display("%6t  %b  %b(%0d)  %b(%0d)  |  %b(%0d)  %b  %b  %b", $time, op, a, a, b, b, y, y, cout, v, zero);
  end endtask

  initial begin
    $dumpfile("tb_C12.vcd"); $dumpvars(0, tb_C12);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C12");   // TODO: personalize
    $display("  time  op  a  b  |  y  cout  v  zero");
    op = 2'd0; a = 4'd12; b = 4'd10; #10; show;
    op = 2'd1; a = 4'd12; b = 4'd10; #10; show;
    op = 2'd2; a = 4'd12; b = 4'd10; #10; show;
    op = 2'd3; a = 4'd12; b = 4'd10; #10; show;
    op = 2'd0; a = 4'd5; b = 4'd10; #10; show;
    op = 2'd1; a = 4'd5; b = 4'd10; #10; show;
    op = 2'd2; a = 4'd7; b = 4'd1; #10; show;
    op = 2'd3; a = 4'd7; b = 4'd1; #10; show;
    op = 2'd2; a = 4'd9; b = 4'd7; #10; show;
    op = 2'd3; a = 4'd3; b = 4'd3; #10; show;
    op = 2'd3; a = 4'd2; b = 4'd3; #10; show;
    op = 2'd2; a = 4'd8; b = 4'd8; #10; show;
    op = 2'd3; a = 4'd8; b = 4'd1; #10; show;
    op = 2'd2; a = 4'd5; b = 4'd4; #10; show;
    op = 2'd0; a = 4'd15; b = 4'd0; #10; show;
    op = 2'd1; a = 4'd0; b = 4'd0; #10; show;
    $finish;
  end
endmodule
