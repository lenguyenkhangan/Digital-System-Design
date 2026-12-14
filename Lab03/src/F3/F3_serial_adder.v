// F3 - Serial adder (book Section 4.6): one full adder plus a D flip-flop that remembers the carry
`timescale 1ns/1ps
//      the operands arrive one bit per clock, LSB first; s is valid before each rising edge
//      uses full_adder_gl (B2) and dff_gl (D4); clrn clears the carry before a new addition
module serial_adder_gl (input a, b, clk, clrn, output s, cout_q);
  wire c, cn;
  wire cnext;

  full_adder_gl u_fa (.a(a), .b(b), .cin(c), .s(s), .cout(cnext));
  dff_gl        u_ff (.d(cnext), .clk(clk), .clrn(clrn), .prn(1'b1), .q(c), .qn(cn));
  buf           g_cq (cout_q, c);
endmodule
