// C2 - 4:1 multiplexer: (a) two-level AND-OR gates, (b) tree of three 2:1 multiplexers (uses mux2_gl, C1)
`timescale 1ns/1ps
//      y = d0 s1's0' + d1 s1's0 + d2 s1 s0' + d3 s1 s0
module mux4_gl (input [3:0] d, input [1:0] s, output y);
  wire s0n, s1n, t0, t1, t2, t3;
  not g_s0n (s0n, s[0]);
  not g_s1n (s1n, s[1]);
  and g_t0  (t0, d[0], s1n, s0n);
  and g_t1  (t1, d[1], s1n, s[0]);
  and g_t2  (t2, d[2], s[1], s0n);
  and g_t3  (t3, d[3], s[1], s[0]);
  or  g_out (y, t0, t1, t2, t3);
endmodule

module mux4_tree (input [3:0] d, input [1:0] s, output y);
  wire ylo, yhi;
  mux2_gl m_lo (.i0(d[0]), .i1(d[1]), .s(s[0]), .y(ylo));
  mux2_gl m_hi (.i0(d[2]), .i1(d[3]), .s(s[0]), .y(yhi));
  mux2_gl m_up (.i0(ylo),  .i1(yhi),  .s(s[1]), .y(y));
endmodule

module mux4_top (input [3:0] d, input [1:0] s, output y_gate, y_tree);
  mux4_gl   u1 (.d(d), .s(s), .y(y_gate));
  mux4_tree u2 (.d(d), .s(s), .y(y_tree));
endmodule
