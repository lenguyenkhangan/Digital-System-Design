// Testbench for exercise A4 (range_detect) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_A4;
  reg  x1, x2, x3, x4;
  wire z1;
  integer i, errors;
  range_detect dut (.x1(x1), .x2(x2), .x3(x3), .x4(x4), .z1(z1));

  task show; begin
    $display("%6t  %b  %b  %b  %b  |  %b", $time, x1, x2, x3, x4, z1);
  end endtask

  initial begin
    $dumpfile("tb_A4.vcd"); $dumpvars(0, tb_A4);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "A4");   // TODO: personalize
    $display("  time  x1  x2  x3  x4  |  z1");
    for (i = 0; i < 16; i = i + 1) begin
      {x1, x2, x3, x4} = i; #10; show;
    end
    $finish;
  end
endmodule
