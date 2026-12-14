// E4 - 4-bit asynchronous (ripple) up counter: every stage toggles (d = qn) and is clocked by the
`timescale 1ns/1ps
//      qn output of the previous stage.  Watch the ripple delay in the waveform! uses dff_gl (D4)
module ripple_cnt4_gl (input clk, clrn, output [3:0] q);
  wire [3:0] qn;
  dff_gl ff0 (.d(qn[0]), .clk(clk),   .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
  dff_gl ff1 (.d(qn[1]), .clk(qn[0]), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl ff2 (.d(qn[2]), .clk(qn[1]), .clrn(clrn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl ff3 (.d(qn[3]), .clk(qn[2]), .clrn(clrn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
endmodule
