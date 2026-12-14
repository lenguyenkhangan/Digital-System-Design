// Testbench for exercise E6 (down_cnt8_jk) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E6;
  reg  clk, clrn;
  wire [2:0] q;
  reg  [2:0] r;
  integer i, errors;
  down_cnt8_jk dut (.clk(clk), .clrn(clrn), .q(q));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0; else r <= r - 1;
  initial begin
    $dumpfile("tb_E6.vcd"); $dumpvars(0, tb_E6);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0;
    $display("Exercise E6 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  y1 y2 y3 (dec)");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 12; i = i + 1) begin
      @(negedge clk);
      $display("%5d    %b  %b  %b  (%0d)", i, q[2], q[1], q[0], q);
    end
    $finish;
  end
endmodule
