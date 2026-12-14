// Testbench for exercise E4 (ripple_cnt4_gl) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E4;
  reg  clk, clrn;
  wire [3:0] q;
  reg  [3:0] r;
  integer i, errors;
  ripple_cnt4_gl dut (.clk(clk), .clrn(clrn), .q(q));
  always #20 clk = ~clk;                      // 40 ns period: the ripple needs time to settle
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0; else r <= r + 1;
  initial begin
    $dumpfile("tb_E4.vcd"); $dumpvars(0, tb_E4);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0;
    $display("Exercise E4 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  q (binary) q (decimal)");
    #25 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 18; i = i + 1) begin
      @(negedge clk);
      $display("%5d    %b   %0d", i, q, q);
    end
    $finish;
  end
endmodule
