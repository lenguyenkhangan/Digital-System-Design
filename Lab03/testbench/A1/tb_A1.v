// Testbench for exercise A1 (gates3_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_A1;
  reg  a, b, c;
  wire y_and;
  wire y_or;
  wire y_nand;
  wire y_nor;
  wire y_xor;
  wire y_xnor;
  wire y_not;
  wire y_buf;
  integer i, errors;
  gates3_gl dut (.a(a), .b(b), .c(c), .y_and(y_and), .y_or(y_or), .y_nand(y_nand), .y_nor(y_nor), .y_xor(y_xor), .y_xnor(y_xnor), .y_not(y_not), .y_buf(y_buf));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b  %b  %b  %b  %b  %b  %b  %b", $time, a, b, c, y_and, y_or, y_nand, y_nor, y_xor, y_xnor, y_not, y_buf);
  end endtask

  initial begin
    $dumpfile("tb_A1.vcd"); $dumpvars(0, tb_A1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "A1");   // TODO: personalize
    $display("  time  a  b  c  |  y_and  y_or  y_nand  y_nor  y_xor  y_xnor  y_not  y_buf");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, c} = i; #10; show;
    end
    $finish;
  end
endmodule
