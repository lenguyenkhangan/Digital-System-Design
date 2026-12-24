`timescale 1ns/1ps
// Lab 1 - Exercise 5: 2:1 multiplexer (3 models + top level)
// Run: iverilog -o sim.vvp ../src/ex5/lab1_ex5.v tb_ex5.v && vvp sim.vvp
module tb_ex5;
  reg  i0, i1, sel;
  wire y_df, y_bh, y_st;
  reg  exp;
  reg  [17:0] SW;
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  mux21_data_flow   U_DF (i0, i1, sel, y_df);
  mux21_Behavioural U_BH (i0, i1, sel, y_bh);
  mux21_structural  U_ST (i0, i1, sel, y_st);
  lab1_ex5          TOP  (SW, LEDG, LEDR);

  task check(input [31:0] name, input got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        $display("FAIL %s: sel=%b i1=%b i0=%b got %b expected %b", name, sel, i1, i0, got, exp);
      end
    end
  endtask

  initial begin
    $dumpfile("ex5.vcd"); $dumpvars(0, tb_ex5);
    checks = 0; errors = 0;
    $display("sel i1 i0 | y");
    for (i = 0; i < 8; i = i + 1) begin
      {sel, i1, i0} = i; SW = i; exp = sel ? i1 : i0; #10;
      $display(" %b  %b  %b  | %b", sel, i1, i0, y_df);
      check("DF", y_df); check("BH", y_bh); check("ST", y_st); check("TOP", LEDG[0]);
      if (LEDG[7:1] !== 7'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LEDs"); end
    end

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
