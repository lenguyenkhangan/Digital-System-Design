// Testbench for exercise C6c (dec4to16_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C6c;
  reg  en;
  reg  [3:0] a;
  wire [15:0] y;
  integer i, errors;
  dec4to16_gl dut (.en(en), .a(a), .y(y));

  task show; begin
    $display("%6t  %b  %b  |  %b", $time, en, a, y);
  end endtask

  initial begin
    $dumpfile("tb_C6c.vcd"); $dumpvars(0, tb_C6c);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C6c");   // TODO: personalize
    $display("  time  en  a  |  y");
    en = 1'd1; a = 4'd0; #10; show;
    en = 1'd1; a = 4'd1; #10; show;
    en = 1'd1; a = 4'd2; #10; show;
    en = 1'd1; a = 4'd3; #10; show;
    en = 1'd1; a = 4'd4; #10; show;
    en = 1'd1; a = 4'd5; #10; show;
    en = 1'd1; a = 4'd6; #10; show;
    en = 1'd1; a = 4'd7; #10; show;
    en = 1'd1; a = 4'd8; #10; show;
    en = 1'd1; a = 4'd9; #10; show;
    en = 1'd1; a = 4'd10; #10; show;
    en = 1'd1; a = 4'd11; #10; show;
    en = 1'd1; a = 4'd12; #10; show;
    en = 1'd1; a = 4'd13; #10; show;
    en = 1'd1; a = 4'd14; #10; show;
    en = 1'd1; a = 4'd15; #10; show;
    en = 1'd0; a = 4'd0; #10; show;
    en = 1'd0; a = 4'd9; #10; show;
    $finish;
  end
endmodule
