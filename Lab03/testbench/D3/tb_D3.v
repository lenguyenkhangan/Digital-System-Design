// Testbench for exercise D3 (master-slave D flip-flop) compared with the D latch of D2
// d changes at different moments: q of the flip-flop changes ONLY just after a rising clk edge,
// q of the latch follows d whenever clk = 1.
`timescale 1ns/1ps
module tb_D3;
  reg  d, clk;
  wire q_ff, qn_ff, q_lat, qn_lat;
  reg  q_ref;
  integer errors;
  dff_ms_gl  ff  (.d(d), .clk(clk), .q(q_ff),  .qn(qn_ff));
  d_latch_gl lat (.d(d), .en(clk),  .q(q_lat), .qn(qn_lat));
  always #10 clk = ~clk;                      // 20 ns clock period
  always @(posedge clk) q_ref <= d;           // reference: what an ideal flip-flop does
  initial begin
    $dumpfile("tb_D3.vcd"); $dumpvars(0, tb_D3);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; d = 0;
    $display("Exercise D3 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $monitor("%6t  clk=%b d=%b | flip-flop q=%b | latch q=%b", $time, clk, d, q_ff, q_lat);
    #13 d = 1;     // while clk = 1
    #4  d = 0;     // still clk = 1: the latch follows, the flip-flop does not
    #10 d = 1;     // clk = 0: master follows d
    #20 d = 0;
    #5  d = 1;     // glitch in the high phase
    #3  d = 0;
    #22 d = 1;
    #40 d = 0;
    #40 $display("--"); 
    $finish;
  end
endmodule
