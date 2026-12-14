// Testbench for exercise E2 (4-bit serial-in parallel-out shift register)
`timescale 1ns/1ps
module tb_E2;
  reg  sin, clk, clrn;
  wire [3:0] q; wire sout;
  reg  [3:0] r;
  reg  [9:0] pattern;
  integer i, errors;
  sipo4_gl dut (.sin(sin), .clk(clk), .clrn(clrn), .q(q), .sout(sout));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn) if (!clrn) r <= 0; else r <= {r[2:0], sin};
  initial begin
    $dumpfile("tb_E2.vcd"); $dumpvars(0, tb_E2);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; sin = 0; pattern = 10'b1101001110;
    $display("Exercise E2 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  time  sin | q    sout");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 9; i >= 0; i = i - 1) begin
      sin = pattern[i];
      @(negedge clk);
      $display("%6t   %b  | %b  %b", $time, sin, q, sout);
    end
    $finish;
  end
endmodule
