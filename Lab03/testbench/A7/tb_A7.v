// Testbench for exercise A7 (parity_top) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_A7;
  reg  [3:0] d;
  reg  p_in;
  wire p_gen;
  wire err;
  integer i, errors;
  parity_top dut (.d(d), .p_in(p_in), .p_gen(p_gen), .err(err));

  task show; begin
    $display("%6t  %b  %b  |  %b  %b", $time, d, p_in, p_gen, err);
  end endtask

  initial begin
    $dumpfile("tb_A7.vcd"); $dumpvars(0, tb_A7);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "A7");   // TODO: personalize
    $display("  time  d  p_in  |  p_gen  err");
    for (i = 0; i < 32; i = i + 1) begin
      {d, p_in} = i; #10; show;
    end
    $finish;
  end
endmodule
