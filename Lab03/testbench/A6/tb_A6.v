// Testbench for exercise A6 (majority3_top) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_A6;
  reg  a, b, c;
  wire z_gl;
  wire z_udp;
  integer i, errors;
  majority3_top dut (.a(a), .b(b), .c(c), .z_gl(z_gl), .z_udp(z_udp));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b  %b", $time, a, b, c, z_gl, z_udp);
  end endtask

  initial begin
    $dumpfile("tb_A6.vcd"); $dumpvars(0, tb_A6);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "A6");   // TODO: personalize
    $display("  time  a  b  c  |  z_gl  z_udp");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, c} = i; #10; show;
    end
    $finish;
  end
endmodule
