// Testbench for exercise E5 (sync_cnt4_gl) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E5;
  reg  clk, clrn;
  reg  en;
  wire [3:0] q; wire tc;
  reg  [3:0] r;
  integer i, errors;
  sync_cnt4_gl dut (.en(en), .clk(clk), .clrn(clrn), .q(q), .tc(tc));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0; else if (en) r <= r + 1;
  initial begin
    $dumpfile("tb_E5.vcd"); $dumpvars(0, tb_E5);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; en = 1;
    $display("Exercise E5 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  en  q     q(dec) tc");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 20; i = i + 1) begin
      en = !(i >= 7 && i <= 9);           // pause counting for clocks 7, 8 and 9
      @(negedge clk);
      $display("%5d    %b   %b  %0d   %b", i, en, q, q, tc);
    end
    $finish;
  end
endmodule
