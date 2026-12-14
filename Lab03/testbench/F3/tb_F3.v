// Testbench for exercise F3 (serial adder): adds two 8-bit numbers, LSB first, one bit per clock
`timescale 1ns/1ps
module tb_F3;
  reg  a, b, clk, clrn;
  wire s, cq;
  reg  [7:0] A, B, S;
  integer i, k, errors;
  serial_adder_gl dut (.a(a), .b(b), .clk(clk), .clrn(clrn), .s(s), .cout_q(cq));
  always #10 clk = ~clk;
  task add8(input [7:0] x, input [7:0] y); begin
    A = x; B = y; S = 0;
    clrn = 0; #2 clrn = 1;                          // clear the carry flip-flop
    for (i = 0; i < 8; i = i + 1) begin
      a = A[i]; b = B[i];
      #5 S[i] = s;                                  // sum bit, valid before the rising edge
      $display("%6t  bit %0d: a=%b b=%b carry_in=%b -> s=%b", $time, i, a, b, cq, s);
      @(negedge clk);
    end
    $display("        %0d + %0d = %0d (serial result) carry out = %b", A, B, S, cq);
  end endtask
  initial begin
    $dumpfile("tb_F3.vcd"); $dumpvars(0, tb_F3);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; a = 0; b = 0;
    $display("Exercise F3 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    @(negedge clk);
    add8(8'd45, 8'd27);
    add8(8'd200, 8'd100);
    $finish;
  end
endmodule
