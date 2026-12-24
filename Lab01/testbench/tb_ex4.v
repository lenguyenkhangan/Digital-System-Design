`timescale 1ns/1ps
// Lab 1 - Exercise 4: 4-bit ripple carry adder (3 models + top level)
// Run: iverilog -o sim.vvp ../src/ex4/lab1_ex4.v tb_ex4.v && vvp sim.vvp
module tb_ex4;
  reg  [3:0] a, b;
  reg  cin;
  wire [3:0] s_st, s_df, s_bh;
  wire c_st, c_df, c_bh;
  reg  [4:0] exp;                   // {cout, sum}
  reg  [17:0] SW;
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  four_bit_adder_STRU U_ST (cin, a, b, s_st, c_st);
  Four_bit_Adder_DF   U_DF (a, b, cin, s_df, c_df);
  Four_bit_Adder_BH   U_BH (a, b, cin, s_bh, c_bh);
  lab1_ex4            TOP  (SW, LEDG, LEDR);

  task check(input [31:0] name, input [4:0] got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        if (errors <= 3)
          $display("FAIL %s: %0d + %0d + %0d got %0d expected %0d", name, a, b, cin, got, exp);
      end
    end
  endtask

  task one(input [3:0] ta, input [3:0] tb, input tc);
    begin
      a = ta; b = tb; cin = tc; SW = {9'b0, tc, ta, tb}; exp = ta + tb + tc; #10;
      check("STRU", {c_st, s_st}); check("DF", {c_df, s_df}); check("BH", {c_bh, s_bh}); check("TOP", LEDG[4:0]);
      if (LEDG[7:5] !== 3'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LEDs"); end
    end
  endtask

  task show(input [3:0] ta, input [3:0] tb, input tc);
    begin
      one(ta, tb, tc);
      $display("%b + %b + %b = %b %b   (%0d + %0d + %0d = %0d)", a, b, cin, c_st, s_st, a, b, cin, {c_st, s_st});
    end
  endtask

  initial begin
    $dumpfile("ex4.vcd"); $dumpvars(0, tb_ex4);
    checks = 0; errors = 0;
    show(0, 0, 0); show(3, 5, 0); show(7, 1, 1); show(9, 7, 0); show(15, 15, 1);
    show(15, 3, 0); show(5, 15, 0); show(15, 0, 0);        // the 3 photos of the board
    show(15, 0, 1);                                        // carry passes all 4 stages
    // full sweep: every value of a, b and cin
    for (i = 0; i < 512; i = i + 1) one(i[7:4], i[3:0], i[8]);

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
