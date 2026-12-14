// Testbench for exercise B5a (rca4_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B5a;
  reg  [3:0] a;
  reg  [3:0] b;
  reg  cin;
  wire [3:0] s;
  wire cout;
  integer i, errors;
  rca4_gl dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

  task show; begin
    $display("%6t  %0d  %0d  %b  |  %0d  %b", $time, a, b, cin, s, cout);
  end endtask

  initial begin
    $dumpfile("tb_B5a.vcd"); $dumpvars(0, tb_B5a);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B5a");   // TODO: personalize
    $display("  time  a  b  cin  |  s  cout");
    a = 4'd0; b = 4'd0; cin = 1'd0; #10; show;
    a = 4'd1; b = 4'd1; cin = 1'd0; #10; show;
    a = 4'd5; b = 4'd3; cin = 1'd0; #10; show;
    a = 4'd7; b = 4'd8; cin = 1'd0; #10; show;
    a = 4'd9; b = 4'd6; cin = 1'd1; #10; show;
    a = 4'd15; b = 4'd1; cin = 1'd0; #10; show;
    a = 4'd8; b = 4'd8; cin = 1'd0; #10; show;
    a = 4'd15; b = 4'd15; cin = 1'd1; #10; show;
    a = 4'd10; b = 4'd5; cin = 1'd0; #10; show;
    a = 4'd12; b = 4'd3; cin = 1'd1; #10; show;
    a = 4'd6; b = 4'd9; cin = 1'd1; #10; show;
    a = 4'd15; b = 4'd0; cin = 1'd1; #10; show;
    a = 4'd3; b = 4'd12; cin = 1'd0; #10; show;
    a = 4'd11; b = 4'd7; cin = 1'd0; #10; show;
    a = 4'd4; b = 4'd4; cin = 1'd1; #10; show;
    a = 4'd13; b = 4'd14; cin = 1'd1; #10; show;
    $finish;
  end
endmodule
