`timescale 1ns/1ps
// Lab 1 - Exercise 2: half adder (3 models + top level)
// Run: iverilog -o sim.vvp ../src/ex2/Lab1_ex2.v tb_ex2.v && vvp sim.vvp
module tb_ex2;
  reg  a, b;
  wire s_df, c_df, s_bh, c_bh, s_st, c_st;
  reg  [1:0] exp;                   // {carry, sum}
  reg  [17:0] SW;
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  half_adder_dataflow   U_DF (a, b, s_df, c_df);
  half_adder_behavior   U_BH (s_bh, c_bh, a, b);
  half_adder_structeral U_ST (a, b, s_st, c_st);
  Lab1_ex2              TOP  (SW, LEDG, LEDR);

  task check(input [31:0] name, input [1:0] got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        $display("FAIL %s: a=%b b=%b got %b expected %b", name, a, b, got, exp);
      end
    end
  endtask

  initial begin
    $dumpfile("ex2.vcd"); $dumpvars(0, tb_ex2);
    checks = 0; errors = 0;
    $display("a b | Carry Sum");
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i; SW = i; exp = a + b; #10;      // the simulator adds: 1 + 1 = 2 = 10
      $display("%b %b |   %b    %b", a, b, c_df, s_df);
      check("DF", {c_df, s_df}); check("BH", {c_bh, s_bh}); check("ST", {c_st, s_st});
      check("TOP", {LEDG[0], LEDG[1]});          // LEDG0 = Carry, LEDG1 = Sum
      if (LEDG[7:2] !== 6'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LEDs"); end
    end

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
