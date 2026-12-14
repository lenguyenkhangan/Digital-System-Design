// Testbench for exercise B4 (sub_top) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B4;
  reg  a, b, bin;
  wire hd;
  wire hb;
  wire fd;
  wire fb;
  integer i, errors;
  sub_top dut (.a(a), .b(b), .bin(bin), .hd(hd), .hb(hb), .fd(fd), .fb(fb));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b  %b  %b  %b", $time, a, b, bin, hd, hb, fd, fb);
  end endtask

  initial begin
    $dumpfile("tb_B4.vcd"); $dumpvars(0, tb_B4);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B4");   // TODO: personalize
    $display("  time  a  b  bin  |  hd  hb  fd  fb");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, bin} = i; #10; show;
    end
    $finish;
  end
endmodule
