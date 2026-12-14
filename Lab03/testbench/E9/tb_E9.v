// Testbench for exercise E9 (seq_cnt_gl) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E9;
  reg  clk, clrn;
  wire [3:0] q;
  reg  [3:0] r;
  integer i, errors;
  seq_cnt_gl dut (.clk(clk), .clrn(clrn), .q(q));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0;
    else r <= (r == 0) ? 1 : (r == 15) ? 2 : (r == 14) ? 0 : r + 2;
  initial begin
    $dumpfile("tb_E9.vcd"); $dumpvars(0, tb_E9);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0;
    $display("Exercise E9 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  y1 y2 y3 y4");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 18; i = i + 1) begin
      @(negedge clk);
      $display("%5d    %b  %b  %b  %b", i, q[3], q[2], q[1], q[0]);
    end
    $finish;
  end
endmodule
