// C3 - 8:1 multiplexer from two 4:1 + one 2:1, and 16:1 multiplexer from five 4:1 (Lab 1 Experiment 7)
`timescale 1ns/1ps
//      uses mux4_gl (C2) and mux2_gl (C1)
module mux8_gl (input [7:0] d, input [2:0] s, output y);
  wire ylo, yhi;
  mux4_gl m_lo (.d(d[3:0]), .s(s[1:0]), .y(ylo));
  mux4_gl m_hi (.d(d[7:4]), .s(s[1:0]), .y(yhi));
  mux2_gl m_up (.i0(ylo),   .i1(yhi),   .s(s[2]), .y(y));
endmodule

module mux16_gl (input [15:0] d, input [3:0] s, output y);
  wire [3:0] w;
  mux4_gl m0   (.d(d[3:0]),   .s(s[1:0]), .y(w[0]));
  mux4_gl m1   (.d(d[7:4]),   .s(s[1:0]), .y(w[1]));
  mux4_gl m2   (.d(d[11:8]),  .s(s[1:0]), .y(w[2]));
  mux4_gl m3   (.d(d[15:12]), .s(s[1:0]), .y(w[3]));
  mux4_gl m_up (.d(w),        .s(s[3:2]), .y(y));
endmodule
