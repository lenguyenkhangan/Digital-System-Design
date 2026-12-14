// E7 - BCD (modulo-10) synchronous up counter with T flip-flops: 0, 1, ..., 9, 0, ...
`timescale 1ns/1ps
//      t0 = 1, t1 = q0 q3', t2 = q0 q1, t3 = q0 q1 q2 + q0 q3 ; carry = q0 q3 (count = 9)
//      uses tff_gl (D5)
module bcd_cnt_gl (input clk, clrn, output [3:0] q, output carry);
  wire [3:0] qn;
  wire t1, t2, t3, t3a;

  and #1 g_t1    (t1,    q[0], qn[3]);
  and #1 g_t2    (t2,    q[0], q[1]);
  and #1 g_t3a   (t3a,   q[0], q[1], q[2]);
  and #1 g_carry (carry, q[0], q[3]);
  or  #1 g_t3    (t3,    t3a,  carry);

  tff_gl ff0 (.t(1'b1), .clk(clk), .clrn(clrn), .q(q[0]), .qn(qn[0]));
  tff_gl ff1 (.t(t1),   .clk(clk), .clrn(clrn), .q(q[1]), .qn(qn[1]));
  tff_gl ff2 (.t(t2),   .clk(clk), .clrn(clrn), .q(q[2]), .qn(qn[2]));
  tff_gl ff3 (.t(t3),   .clk(clk), .clrn(clrn), .q(q[3]), .qn(qn[3]));
endmodule
