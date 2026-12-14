// D5 - JK flip-flop and T flip-flop built from dff_gl (D4) plus gates
`timescale 1ns/1ps
//      JK: Q+ = J Q' + K' Q (book Equation 2.17)     T: Q+ = T ^ Q
module jkff_gl (input j, k, clk, clrn, output q, qn);
  wire kn, t1, t2, d;
  not #1 g_kn (kn, k);
  and #1 g_t1 (t1, j,  qn);
  and #1 g_t2 (t2, kn, q);
  or  #1 g_d  (d,  t1, t2);
  dff_gl u_ff (.d(d), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q), .qn(qn));
endmodule

module tff_gl (input t, clk, clrn, output q, qn);
  wire d;
  xor #1 g_d  (d, t, q);
  dff_gl u_ff (.d(d), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q), .qn(qn));
endmodule
