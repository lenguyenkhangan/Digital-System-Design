// Testbench for exercise C8a (enc8to3_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C8a;
  reg  [7:0] x;
  wire [2:0] y;
  integer i, errors;
  enc8to3_gl dut (.x(x), .y(y));

  task show; begin
    $display("%6t  %b  |  %b", $time, x, y);
  end endtask

  initial begin
    $dumpfile("tb_C8a.vcd"); $dumpvars(0, tb_C8a);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C8a");   // TODO: personalize
    $display("  time  x  |  y");
    x = 8'd1; #10; show;
    x = 8'd2; #10; show;
    x = 8'd4; #10; show;
    x = 8'd8; #10; show;
    x = 8'd16; #10; show;
    x = 8'd32; #10; show;
    x = 8'd64; #10; show;
    x = 8'd128; #10; show;
    $finish;
  end
endmodule
