// C5 - 1:4 demultiplexer: the input d is routed to output y[s]; the other outputs are 0
`timescale 1ns/1ps
module demux4_gl (input d, input [1:0] s, output [3:0] y);
  wire s0n, s1n;
  not g_s0n (s0n, s[0]);
  not g_s1n (s1n, s[1]);
  and g0 (y[0], d, s1n, s0n);
  and g1 (y[1], d, s1n, s[0]);
  and g2 (y[2], d, s[1], s0n);
  and g3 (y[3], d, s[1], s[0]);
endmodule
