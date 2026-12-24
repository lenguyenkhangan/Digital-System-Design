`timescale 1ns/1ps
// Lab 1 - Exercise 6: 4:1 multiplexer (4 models + top level)
// Run: iverilog -o sim.vvp ../src/ex6/lab1_ex6.v tb_ex6.v && vvp sim.vvp
module tb_ex6;
  reg  [3:0] d;                     // d[k] = input ik
  reg  s1, s0;
  wire y_st, y_df, y_b1, y_b2;
  reg  exp;
  reg  [17:0] SW;
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  mux41_structural U_ST (d[0], d[1], d[2], d[3], s0, s1, y_st);
  mux41_df         U_DF (d[0], d[1], d[2], d[3], s0, s1, y_df);
  mux41beh_v1      U_B1 (d[0], d[1], d[2], d[3], s0, s1, y_b1);
  mux41beh_v2      U_B2 (d[0], d[1], d[2], d[3], s0, s1, y_b2);
  lab1_ex6         TOP  (SW, LEDG, LEDR);

  task check(input [31:0] name, input got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        if (errors <= 3)
          $display("FAIL %s: s1s0=%b%b d=%b got %b expected %b", name, s1, s0, d, got, exp);
      end
    end
  endtask

  initial begin
    $dumpfile("ex6.vcd"); $dumpvars(0, tb_ex6);
    checks = 0; errors = 0;
    for (i = 0; i < 64; i = i + 1) begin
      {s1, s0, d} = i; SW = 0; SW[17:16] = {s1, s0}; SW[3:0] = d;
      exp = (d >> {s1, s0}) & 1; #10;            // shift the chosen input to bit 0
      check("STRU", y_st); check("DF", y_df); check("BH1", y_b1); check("BH2", y_b2);
      check("TOP", LEDG[0]);
      if (LEDG[7:1] !== 7'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LEDs"); end
      if (d == (4'b1 << {s1, s0}))
        $display("s1 s0 = %b %b, only i%0d = 1 -> y = %b", s1, s0, {s1, s0}, y_st);
    end

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
