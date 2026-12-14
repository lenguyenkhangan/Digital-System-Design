// Testbench for exercise E11 (lfsr4_gl) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E11;
  reg  clk, rstn;
  wire [3:0] q;
  reg  [3:0] r;
  integer i, errors;
  lfsr4_gl dut (.clk(clk), .rstn(rstn), .q(q));
  always #10 clk = ~clk;
  always @(posedge clk or negedge rstn) if (!rstn) r <= 4'b0001; else r <= {r[2:0], r[3] ^ r[2]};
  initial begin
    $dumpfile("tb_E11.vcd"); $dumpvars(0, tb_E11);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; rstn = 0;
    $display("Exercise E11 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  q     (dec)");
    #15 rstn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 17; i = i + 1) begin
      @(negedge clk);
      $display("%5d    %b  (%0d)", i, q, q);
    end
    $finish;
  end
endmodule
