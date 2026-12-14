// Testbench for exercise C3a (mux8_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C3a;
  reg  [2:0] s;
  reg  [7:0] d;
  wire y;
  integer i, errors;
  mux8_gl dut (.s(s), .d(d), .y(y));

  task show; begin
    $display("%6t  %b  %b  |  %b", $time, s, d, y);
  end endtask

  initial begin
    $dumpfile("tb_C3a.vcd"); $dumpvars(0, tb_C3a);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C3a");   // TODO: personalize
    $display("  time  s  d  |  y");
    s = 3'd0; d = 8'd1; #10; show;
    s = 3'd0; d = 8'd254; #10; show;
    s = 3'd1; d = 8'd2; #10; show;
    s = 3'd1; d = 8'd253; #10; show;
    s = 3'd2; d = 8'd4; #10; show;
    s = 3'd2; d = 8'd251; #10; show;
    s = 3'd3; d = 8'd8; #10; show;
    s = 3'd3; d = 8'd247; #10; show;
    s = 3'd4; d = 8'd16; #10; show;
    s = 3'd4; d = 8'd239; #10; show;
    s = 3'd5; d = 8'd32; #10; show;
    s = 3'd5; d = 8'd223; #10; show;
    s = 3'd6; d = 8'd64; #10; show;
    s = 3'd6; d = 8'd191; #10; show;
    s = 3'd7; d = 8'd128; #10; show;
    s = 3'd7; d = 8'd127; #10; show;
    $finish;
  end
endmodule
