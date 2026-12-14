// Testbench for exercise E1 (4-bit register with load enable)
`timescale 1ns/1ps
module tb_E1;
  reg  [3:0] din; reg load, clk, clrn;
  wire [3:0] q;
  reg  [3:0] r;
  integer i, errors;
  reg4_gl dut (.din(din), .load(load), .clk(clk), .clrn(clrn), .q(q));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0; else if (load) r <= din;
  initial begin
    $dumpfile("tb_E1.vcd"); $dumpvars(0, tb_E1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; load = 0; din = 0;
    $display("Exercise E1 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  time  load din  | q (after the rising edge)");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 0; i < 10; i = i + 1) begin
      din = (i * 7 + 3) % 16; load = (i % 3 != 1);
      @(negedge clk);
      $display("%6t   %b   %b | %b", $time, load, din, q);
    end
    $finish;
  end
endmodule
