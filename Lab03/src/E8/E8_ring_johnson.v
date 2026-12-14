// E8 - 4-bit ring counter and 4-bit Johnson counter (book Table 2.11), q = {y1, y2, y3, y4}
`timescale 1ns/1ps
//      ring:    shift right, y1 <= y4  (reset to 1000 with the asynchronous preset)  4 states
//      Johnson: shift right, y1 <= y4' (reset to 0000)                                8 states
//      uses dff_gl (D4)
module ring4_gl (input clk, rstn, output [3:0] q);
  wire [3:0] qn;
  dff_gl ff1 (.d(q[0]), .clk(clk), .clrn(1'b1), .prn(rstn), .q(q[3]), .qn(qn[3]));
  dff_gl ff2 (.d(q[3]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(q[2]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff4 (.d(q[1]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
endmodule

module johnson4_gl (input clk, rstn, output [3:0] q);
  wire [3:0] qn;
  dff_gl ff1 (.d(qn[0]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
  dff_gl ff2 (.d(q[3]),  .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(q[2]),  .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff4 (.d(q[1]),  .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
endmodule

module ring_johnson_top (input clk, rstn, output [3:0] q_ring, q_john);
  ring4_gl    u1 (.clk(clk), .rstn(rstn), .q(q_ring));
  johnson4_gl u2 (.clk(clk), .rstn(rstn), .q(q_john));
endmodule
