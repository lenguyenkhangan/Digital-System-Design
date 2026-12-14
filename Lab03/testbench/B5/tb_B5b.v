// Testbench for exercise B5b (rca8_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_B5b;
  reg  [7:0] a;
  reg  [7:0] b;
  reg  cin;
  wire [7:0] s;
  wire cout;
  integer i, errors;
  rca8_gl dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

  task show; begin
    $display("%6t  %0d  %0d  %b  |  %0d  %b", $time, a, b, cin, s, cout);
  end endtask

  initial begin
    $dumpfile("tb_B5b.vcd"); $dumpvars(0, tb_B5b);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "B5b");   // TODO: personalize
    $display("  time  a  b  cin  |  s  cout");
    a = 8'd0; b = 8'd0; cin = 1'd0; #10; show;
    a = 8'd1; b = 8'd1; cin = 1'd0; #10; show;
    a = 8'd100; b = 8'd27; cin = 1'd0; #10; show;
    a = 8'd127; b = 8'd1; cin = 1'd0; #10; show;
    a = 8'd255; b = 8'd1; cin = 1'd0; #10; show;
    a = 8'd200; b = 8'd100; cin = 1'd1; #10; show;
    a = 8'd15; b = 8'd1; cin = 1'd0; #10; show;
    a = 8'd240; b = 8'd16; cin = 1'd0; #10; show;
    a = 8'd128; b = 8'd128; cin = 1'd0; #10; show;
    a = 8'd255; b = 8'd255; cin = 1'd1; #10; show;
    a = 8'd85; b = 8'd170; cin = 1'd1; #10; show;
    a = 8'd99; b = 8'd99; cin = 1'd0; #10; show;
    $finish;
  end
endmodule
