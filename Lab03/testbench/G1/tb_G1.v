// Testbench for exercise G1 - proves the fixed Lab 1 modules
`timescale 1ns/1ps
module tb_G1;
  reg  a, b, c;
  reg  [3:0] in; reg [1:0] s;
  wire s1, c1, s2, c2, y;
  wire [17:0] LEDR; wire [7:0] LEDG;
  integer i, errors;
  full_adder_STRU f1 (.A(a), .B(b), .Cin(c), .Sum(s1), .Carry(c1));
  full_adder_BH1  f2 (.A(a), .B(b), .Cin(c), .S(s2), .Cout(c2));
  mux41beh_v1     m  (.in(in), .s(s), .y(y));
  lab1_ex1        top (.SW({15'd0, b, a, 1'b0}), .LEDG(LEDG), .LEDR(LEDR));
  initial begin
    $dumpfile("tb_G1.vcd"); $dumpvars(0, tb_G1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; in = 4'b0110;
    $display("Exercise G1 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  a b cin | STRU s c | BH1 s c");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, c} = i; #10;
      $display("  %b %b  %b  |      %b %b |     %b %b", a, b, c, s1, c1, s2, c2);
    end
    $display("  in = 0110:  s | y");
    for (i = 0; i < 4; i = i + 1) begin
      s = i; #10; $display("              %b | %b", s, y);
    end
    $display("  SW2 SW1 | LEDG[6:0] = and or not nand nor xor xnor");
    for (i = 0; i < 4; i = i + 1) begin
      {b, a} = i; #10; $display("   %b   %b  | %b", b, a, LEDG[6:0]);
    end
    $finish;
  end
endmodule
