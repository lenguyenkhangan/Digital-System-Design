`timescale 1ns/1ps
// Lab 1 - Exercise 7: 16:1 multiplexer from five 4:1 MUX (+ top level)
// Run: iverilog -o sim.vvp ../src/ex7/lab1_ex7.v tb_ex7.v && vvp sim.vvp
module tb_ex7;
  reg  [15:0] d;
  reg  [3:0]  s;                    // s3 s2 s1 s0
  wire y;
  reg  exp;
  reg  [17:0] SW;
  reg  [3:0]  KEY;                  // real keys: 0 = pressed
  wire [7:0]  LEDG;
  wire [17:0] LEDR;
  integer i, checks, errors;

  mux161_structural DUT (d, s[0], s[1], s[2], s[3], y);
  lab1_ex7          TOP (SW, KEY, LEDG, LEDR);

  task check(input [31:0] name, input got);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        if (errors <= 3)
          $display("FAIL %s: s=%b d=%h got %b expected %b", name, s, d, got, exp);
      end
    end
  endtask

  task one(input [3:0] ts, input [15:0] td);
    begin
      s = ts; d = td; SW = {ts[1:0], td}; KEY = {2'b11, ~ts[3:2]};
      exp = (td >> ts) & 1; #10;
      check("MUX", y); check("TOP", LEDG[0]);
      if (LEDG[7:1] !== 7'b0 || LEDR !== SW) begin errors = errors + 1; $display("FAIL LEDs"); end
    end
  endtask

  initial begin
    $dumpfile("ex7.vcd"); $dumpvars(0, tb_ex7);
    checks = 0; errors = 0;
    for (i = 0; i < 16; i = i + 1) begin          // short part, saved in the waveform
      one(i, 16'b1 << i);                         // only the chosen input is 1
      $display("s=%b d=%h -> y=%b   (D%0d)", s, d, y, i);
      one(i, ~(16'b1 << i));                      // only the chosen input is 0
    end
    $dumpoff;
    // full sweep: every value of the 4 select bits and the 16 data bits
    for (i = 0; i < 1048576; i = i + 1) one(i[19:16], i[15:0]);

    $display("Checks = %0d, Errors = %0d", checks, errors);
    if (errors == 0) $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
