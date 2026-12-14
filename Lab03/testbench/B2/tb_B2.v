// Testbench for exercise B2 (full_adder_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B2;
  reg  a, b, cin;
  wire s;
  wire cout;
  integer i, errors;
  full_adder_gl dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b  %b", $time, a, b, cin, s, cout);
  end endtask

  initial begin
    $dumpfile("tb_B2.vcd"); $dumpvars(0, tb_B2);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B2");   // TODO: personalize
    $display("  time  a  b  cin  |  s  cout");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i; #10; show;
    end
    $finish;
  end
endmodule
