// Testbench for exercise B1 (ha_nand) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B1;
  reg  a, b;
  wire s;
  wire c;
  integer i, errors;
  ha_nand dut (.a(a), .b(b), .s(s), .c(c));

  task show; begin
    $display("%6t  %b  %b  |  %b  %b", $time, a, b, s, c);
  end endtask

  initial begin
    $dumpfile("tb_B1.vcd"); $dumpvars(0, tb_B1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B1");   // TODO: personalize
    $display("  time  a  b  |  s  c");
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i; #10; show;
    end
    $finish;
  end
endmodule
