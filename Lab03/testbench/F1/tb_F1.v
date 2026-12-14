// Testbench for exercise F1 (Moore "101" detector) - z is 1 during the clock AFTER the final 1 arrives
`timescale 1ns/1ps
module tb_F1;
  reg  x, clk, clrn;
  wire z; wire [1:0] q;
  reg  [1:0] r;
  reg  [15:0] stream;
  integer i, errors;
  moore101_gl dut (.x(x), .clk(clk), .clrn(clrn), .z(z), .q(q));
  always #10 clk = ~clk;
  // reference state machine (S0 = 0, S1 = 1, S2 = 2, S3 = 3)
  always @(posedge clk or negedge clrn)
    if (!clrn) r <= 0;
    else case (r)
      0: r <= x ? 1 : 0;
      1: r <= x ? 1 : 2;
      2: r <= x ? 3 : 0;
      3: r <= x ? 1 : 2;
    endcase
  initial begin
    $dumpfile("tb_F1.vcd"); $dumpvars(0, tb_F1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; x = 0;
    stream = 16'b0101_1010_0101_1011;   // contains overlapping 101 patterns
    $display("Exercise F1 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  x | state(q1 q0)  z");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 15; i >= 0; i = i - 1) begin
      x = stream[i];
      @(negedge clk);
      $display("%5d    %b |    %b        %b", 16 - i, x, q, z);
    end
    $finish;
  end
endmodule
