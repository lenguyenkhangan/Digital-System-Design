// D2 - Gated (clocked) SR latch and gated D latch (level sensitive: transparent while en = 1)
`timescale 1ns/1ps
//      uses sr_latch_nand (D1)
module gated_sr_latch (input s, r, en, output q, qn);
  wire sn, rn;
  nand #1 g_s (sn, s, en);
  nand #1 g_r (rn, r, en);
  sr_latch_nand u_latch (.sn(sn), .rn(rn), .q(q), .qn(qn));
endmodule

module d_latch_gl (input d, en, output q, qn);
  wire dn, sn, rn;
  not  #1 g_dn (dn, d);
  nand #1 g_s  (sn, d,  en);
  nand #1 g_r  (rn, dn, en);
  sr_latch_nand u_latch (.sn(sn), .rn(rn), .q(q), .qn(qn));
endmodule
