// Testbench for exercise A2 (nand_universal) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_A2;
  reg  a, b;
  wire y_not;
  wire y_and;
  wire y_or;
  wire y_nor;
  wire y_xor;
  integer i, errors;
  nand_universal dut (.a(a), .b(b), .y_not(y_not), .y_and(y_and), .y_or(y_or), .y_nor(y_nor), .y_xor(y_xor));

  task show; begin
    $display("%6t  %b  %b  |  %b  %b  %b  %b  %b", $time, a, b, y_not, y_and, y_or, y_nor, y_xor);
  end endtask

  initial begin
    $dumpfile("tb_A2.vcd"); $dumpvars(0, tb_A2);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "A2");   // TODO: personalize
    $display("  time  a  b  |  y_not  y_and  y_or  y_nor  y_xor");
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i; #10; show;
    end
    $finish;
  end
endmodule
