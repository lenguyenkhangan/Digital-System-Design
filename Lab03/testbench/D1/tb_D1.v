// Testbench for exercise D1 (SR latches) - set, hold, reset, hold, forbidden input, then release
`timescale 1ns/1ps
module tb_D1;
  reg  s, r, sn, rn;
  wire q1, qn1, q2, qn2;
  integer errors;
  sr_latch_nor  u1 (.s(s),   .r(r),   .q(q1), .qn(qn1));
  sr_latch_nand u2 (.sn(sn), .rn(rn), .q(q2), .qn(qn2));
  task step(input vs, input vr, input [8*10-1:0] what); begin
    s = vs; r = vr; sn = ~vs; rn = ~vr; #10;
    $display("%6t  s=%b r=%b (sn=%b rn=%b) | NOR: q=%b qn=%b | NAND: q=%b qn=%b  %0s", $time, s, r, sn, rn, q1, qn1, q2, qn2, what);
  end endtask
  initial begin
    $dumpfile("tb_D1.vcd"); $dumpvars(0, tb_D1);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise D1 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    step(0, 0, "power-up");
    step(1, 0, "set");
    step(0, 0, "hold");
    step(0, 1, "reset");
    step(0, 0, "hold");
    step(1, 0, "set");
    step(1, 1, "forbidden");
    step(0, 1, "reset");
    step(0, 0, "hold");
    $finish;
  end
endmodule
