`timescale 1ns/1ps
// Lab 1 - Exercise 1: all logic gates (3 models + top level)
// Run: iverilog -o sim.vvp ../src/ex1/lab1_ex1.v tb_ex1.v && vvp sim.vvp
module tb_ex1;
  reg  a, b;
  wire [6:0] y_df, y_bh, y_gl;      // {AND, OR, NOT, NAND, NOR, XOR, XNOR}
  reg  [6:0] exp;
  reg  [17:0] SW;
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  allgate_DF U_DF (a, b, y_df[6], y_df[5], y_df[4], y_df[3], y_df[2], y_df[1], y_df[0]);
  allgate_BH U_BH (a, b, y_bh[6], y_bh[5], y_bh[4], y_bh[3], y_bh[2], y_bh[1], y_bh[0]);
  allgate_GL U_GL (a, b, y_gl[6], y_gl[5], y_gl[4], y_gl[3], y_gl[2], y_gl[1], y_gl[0]);
  lab1_ex1   TOP  (SW, LEDG, LEDR);

  // expected values: the truth table, typed by hand
  function [6:0] truth(input [1:0] ab);
    case (ab)
      2'b00: truth = 7'b0011101;
      2'b01: truth = 7'b0111010;
      2'b10: truth = 7'b0101010;
      2'b11: truth = 7'b1100001;
    endcase
  endfunction

  task check(input [31:0] name, input [6:0] got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        $display("FAIL %s: a=%b b=%b got %b expected %b", name, a, b, got, exp);
      end
    end
  endtask

  initial begin
    $dumpfile("ex1.vcd"); $dumpvars(0, tb_ex1);
    checks = 0; errors = 0; SW = 0;
    $display("a b | AND OR NOT NAND NOR XOR XNOR | expected");
    for (i = 0; i < 4; i = i + 1) begin          // the 3 models
      {a, b} = i; exp = truth(i); #10;
      $display("%b %b |  %b   %b   %b   %b    %b   %b   %b   | %b", a, b, y_df[6],
               y_df[5], y_df[4], y_df[3], y_df[2], y_df[1], y_df[0], exp);
      check("DF", y_df); check("BH", y_bh); check("GL", y_gl);
    end
    for (i = 0; i < 16; i = i + 1) begin         // top level: model select and a, b
      SW = 0; {SW[17:16], SW[1:0]} = i; {a, b} = i; exp = truth(i); #10;
      check("TOP", LEDG[6:0]);
      if (LEDG[7] !== 1'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LED7/LEDR"); end
    end

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
