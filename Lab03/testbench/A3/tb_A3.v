// Testbench for exercise A3 (nor_universal) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_A3;
  reg  a, b;
  wire y_not;
  wire y_or;
  wire y_and;
  wire y_nand;
  wire y_xnor;
  integer i, errors;
  nor_universal dut (.a(a), .b(b), .y_not(y_not), .y_or(y_or), .y_and(y_and), .y_nand(y_nand), .y_xnor(y_xnor));

  task show; begin
    $display("%6t  %b  %b  |  %b  %b  %b  %b  %b", $time, a, b, y_not, y_or, y_and, y_nand, y_xnor);
  end endtask

  initial begin
    $dumpfile("tb_A3.vcd"); $dumpvars(0, tb_A3);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "A3");   // TODO: personalize
    $display("  time  a  b  |  y_not  y_or  y_and  y_nand  y_xnor");
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i; #10; show;
    end
    $finish;
  end
endmodule
