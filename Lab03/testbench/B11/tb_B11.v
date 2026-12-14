// Testbench for exercise B11 (bcd_add1_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B11;
  reg  [3:0] a;
  reg  [3:0] b;
  reg  cin;
  wire cout;
  wire [3:0] s;
  integer i, errors;
  bcd_add1_gl dut (.a(a), .b(b), .cin(cin), .cout(cout), .s(s));

  task show; begin
    $display("%6t  %0d  %0d  %b  |  %b  %0d", $time, a, b, cin, cout, s);
  end endtask

  initial begin
    $dumpfile("tb_B11.vcd"); $dumpvars(0, tb_B11);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B11");   // TODO: personalize
    $display("  time  a  b  cin  |  cout  s");
    a = 4'd0; b = 4'd0; cin = 1'd0; #10; show;
    a = 4'd2; b = 4'd3; cin = 1'd0; #10; show;
    a = 4'd4; b = 4'd5; cin = 1'd0; #10; show;
    a = 4'd5; b = 4'd5; cin = 1'd0; #10; show;
    a = 4'd9; b = 4'd1; cin = 1'd0; #10; show;
    a = 4'd7; b = 4'd6; cin = 1'd0; #10; show;
    a = 4'd8; b = 4'd8; cin = 1'd0; #10; show;
    a = 4'd9; b = 4'd9; cin = 1'd0; #10; show;
    a = 4'd9; b = 4'd9; cin = 1'd1; #10; show;
    a = 4'd6; b = 4'd3; cin = 1'd1; #10; show;
    a = 4'd4; b = 4'd4; cin = 1'd1; #10; show;
    a = 4'd3; b = 4'd7; cin = 1'd0; #10; show;
    a = 4'd5; b = 4'd8; cin = 1'd0; #10; show;
    a = 4'd9; b = 4'd0; cin = 1'd1; #10; show;
    a = 4'd1; b = 4'd8; cin = 1'd0; #10; show;
    a = 4'd8; b = 4'd7; cin = 1'd1; #10; show;
    $finish;
  end
endmodule
