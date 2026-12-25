// D4 experiment: d changes only 1 ns before a rising clock edge
`timescale 1ns/1ps
module tb_D4x;
  reg d, clk, clrn, prn;
  wire q, qn;
  dff_gl dut (.d(d), .clk(clk), .clrn(clrn), .prn(prn), .q(q), .qn(qn));
  always #10 clk = ~clk;
  initial begin
    $dumpfile("tb_D4x.vcd"); $dumpvars(0, tb_D4x);
    $timeformat(-9, 0, " ns", 7);
    clk = 0; d = 0; clrn = 0; prn = 1;
    $display("Exercise D4 (1 ns experiment) - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");
    $monitor("%6t  clk=%b d=%b | q=%b qn=%b", $time, clk, d, q, qn);
    #15 clrn = 1;
    #14 d = 1;     // t = 29 : 1 ns before the edge at t = 30
    #20 d = 0;     // t = 49 : 1 ns before the edge at t = 50
    #35;
    $finish;
  end
endmodule
