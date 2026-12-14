// E5 - 4-bit synchronous up counter with enable and terminal count, built from T flip-flops (D5)
`timescale 1ns/1ps
//      t0 = en, t1 = en q0, t2 = en q0 q1, t3 = en q0 q1 q2, tc = en q0 q1 q2 q3
module sync_cnt4_gl (input en, clk, clrn, output [3:0] q, output tc);
  wire t1, t2, t3;
  wire [3:0] qn;

  and #1 g_t1 (t1, en, q[0]);
  and #1 g_t2 (t2, t1, q[1]);
  and #1 g_t3 (t3, t2, q[2]);
  and #1 g_tc (tc, t3, q[3]);

  tff_gl ff0 (.t(en), .clk(clk), .clrn(clrn), .q(q[0]), .qn(qn[0]));
  tff_gl ff1 (.t(t1), .clk(clk), .clrn(clrn), .q(q[1]), .qn(qn[1]));
  tff_gl ff2 (.t(t2), .clk(clk), .clrn(clrn), .q(q[2]), .qn(qn[2]));
  tff_gl ff3 (.t(t3), .clk(clk), .clrn(clrn), .q(q[3]), .qn(qn[3]));
endmodule
