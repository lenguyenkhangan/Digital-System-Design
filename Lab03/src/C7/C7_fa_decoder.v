// C7 - Full adder from a 3:8 decoder and two OR gates (book Example 2.15: a decoder generates all minterms)
`timescale 1ns/1ps
//      s = sum m(1, 2, 4, 7), cout = sum m(3, 5, 6, 7) with the minterm index {a, b, cin}
module fa_dec_gl (input a, b, cin, output s, cout);
  wire [7:0] m;
  dec3to8_gl u_dec  (.a({a, b, cin}), .en(1'b1), .y(m));
  or         g_s    (s,    m[1], m[2], m[4], m[7]);
  or         g_cout (cout, m[3], m[5], m[6], m[7]);
endmodule
