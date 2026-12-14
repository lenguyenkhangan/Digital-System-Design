// Testbench for exercise D4 (6-NAND D flip-flop with asynchronous clear and preset)
`timescale 1ns/1ps
module tb_D4;
  reg  d, clk, clrn, prn;
  wire q, qn;
  reg  q_ref;
  integer errors;
  dff_gl dut (.d(d), .clk(clk), .clrn(clrn), .prn(prn), .q(q), .qn(qn));
  always #10 clk = ~clk;
  // reference model: asynchronous clear / preset, otherwise q <= d at the rising edge
  always @(posedge clk or negedge clrn or negedge prn)
    if (!clrn) q_ref <= 0; else if (!prn) q_ref <= 1; else q_ref <= d;
  initial begin
    $dumpfile("tb_D4.vcd"); $dumpvars(0, tb_D4);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; d = 0; clrn = 0; prn = 1;
    $display("Exercise D4 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $monitor("%6t  clk=%b clrn=%b prn=%b d=%b | q=%b qn=%b", $time, clk, clrn, prn, d, q, qn);
    #15 clrn = 1;                  // release clear (q = 0)
    #10 d = 1;                     // sampled at t = 30
    #20 d = 0;                     // sampled at t = 50
    #20 d = 1;                     // sampled at t = 70
    #10 clrn = 0;                  // ASYNCHRONOUS clear at t = 75 - no clock edge needed
    #8  clrn = 1;
    #18 prn = 0;                   // ASYNCHRONOUS preset at t = 101
    #3  prn = 1; d = 0;            // released at t = 104; the next rising edge (t = 110) loads 0
    #30 d = 1;
    #40 d = 0;
    #30;
    $finish;
  end
endmodule
