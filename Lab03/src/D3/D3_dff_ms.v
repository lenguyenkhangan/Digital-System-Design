// D3 - Positive-edge-triggered master-slave D flip-flop made of two D latches (uses d_latch_gl, D2)
`timescale 1ns/1ps
//      master is transparent while clk = 0, slave while clk = 1  ->  q takes d at the rising edge
module dff_ms_gl (input d, clk, output q, qn);
  wire clkn, qm, qmn;
  not #1 g_clkn (clkn, clk);
  d_latch_gl master (.d(d),  .en(clkn), .q(qm), .qn(qmn));
  d_latch_gl slave  (.d(qm), .en(clk),  .q(q),  .qn(qn));
endmodule
