`timescale 1ns/1ps
// Lab 1 - Exercise 3: full adder (5 models + top level)
// Run: iverilog -o sim.vvp ../src/ex3/lab1_ex3.v tb_ex3.v && vvp sim.vvp
module tb_ex3;
  reg  a, b, cin;
  wire s_df, c_df, s_b1, c_b1, s_b2, c_b2, s_b3, c_b3, s_st, c_st;
  reg  [1:0] exp;                   // {Cout, S}
  reg  [17:0] SW;
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  full_adder_DF   U_DF (a, b, cin, s_df, c_df);
  full_adder_BH1  U_B1 (a, b, cin, s_b1, c_b1);
  full_adder_BH2  U_B2 (a, b, cin, s_b2, c_b2);
  full_adder_BH   U_B3 (a, b, cin, s_b3, c_b3);
  full_adder_STRU U_ST (a, b, cin, s_st, c_st);
  lab1_ex3        TOP  (SW, LEDG, LEDR);

  task check(input [31:0] name, input [1:0] got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        $display("FAIL %s: a=%b b=%b cin=%b got %b expected %b", name, a, b, cin, got, exp);
      end
    end
  endtask

  initial begin
    $dumpfile("ex3.vcd"); $dumpvars(0, tb_ex3);
    checks = 0; errors = 0;
    $display("a b cin | Cout S");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i; SW = i; exp = a + b + cin; #10;
      $display("%b %b  %b  |  %b   %b", a, b, cin, c_df, s_df);
      check("DF",  {c_df, s_df}); check("BH1", {c_b1, s_b1}); check("BH2", {c_b2, s_b2});
      check("BH",  {c_b3, s_b3}); check("STRU", {c_st, s_st});
      check("TOP", {LEDG[0], LEDG[1]});          // LEDG0 = Cout, LEDG1 = S
      if (LEDG[7:2] !== 6'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LEDs"); end
    end

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
