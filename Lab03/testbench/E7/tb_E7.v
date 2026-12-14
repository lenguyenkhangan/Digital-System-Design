// Testbench for exercise E7 (bcd_cnt_gl) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E7;
  reg  clk, clrn;
  wire [3:0] q; wire carry;
  reg  [3:0] r;
  integer i, errors;
  bcd_cnt_gl dut (.clk(clk), .clrn(clrn), .q(q), .carry(carry));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0; else r <= (r == 9) ? 0 : r + 1;
  initial begin
    $dumpfile("tb_E7.vcd"); $dumpvars(0, tb_E7);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0;
    $display("Exercise E7 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  q     dec carry");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 22; i = i + 1) begin
      @(negedge clk);
      $display("%5d    %b  %0d   %b", i, q, q, carry);
    end
    $finish;
  end
endmodule
