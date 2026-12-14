// Testbench for exercise F2 (Mealy "101" detector) - z is 1 in the SAME clock as the final 1
// The row shows x and z just BEFORE the rising edge and the state AFTER it.
`timescale 1ns/1ps
module tb_F2;
  reg  x, clk, clrn;
  wire z; wire [1:0] q;
  reg  [1:0] r;
  reg  [15:0] stream;
  reg  zs;
  integer i, errors;
  mealy101_gl dut (.x(x), .clk(clk), .clrn(clrn), .z(z), .q(q));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn)
    if (!clrn) r <= 0;
    else case (r)
      0: r <= x ? 1 : 0;
      1: r <= x ? 1 : 2;
      default: r <= x ? 1 : 0;
    endcase
  initial begin
    $dumpfile("tb_F2.vcd"); $dumpvars(0, tb_F2);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; x = 0;
    stream = 16'b0101_1010_0101_1011;   // the same input as F1
    $display("Exercise F2 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  x  z | next state(q1 q0)");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 15; i >= 0; i = i - 1) begin
      x = stream[i];
      #3 zs = z;                       // z of this bit, sampled before the edge
      @(negedge clk);
      $display("%5d    %b  %b |    %b", 16 - i, x, zs, q);
    end
    $finish;
  end
endmodule
