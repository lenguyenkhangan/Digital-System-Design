`timescale 1ns/1ps
// tb_step1_extra: Lab Exercise 7, check question 2 - let the PC run on without redirect
//   cycle 22 -> PCF = 0x54 (word 21, the first word after riscvtest = nop 00000013)
//   cycle 65 -> PCF = 0x100: imem uses only a[7:2], so the address wraps to word 0
module tb_step1_extra;
  reg         clk = 0, reset = 1;
  wire [31:0] PCF, InstrF, PCPlus4F;
  integer     cycle = 0, errors = 0;

  step1_fetch dut(clk, reset, 1'b0, 32'h0, PCF, InstrF, PCPlus4F);
  always #5 clk = ~clk;

  initial begin
    #17 reset = 0;
    repeat (65) begin
      cycle = cycle + 1;
      @(negedge clk); #1;
      if (cycle >= 20 && cycle <= 23 || cycle >= 64)
        $display("%3d | PCF=%h InstrF=%h PCPlus4F=%h", cycle, PCF, InstrF, PCPlus4F);
      if (PCF !== 4 * (cycle - 1)) errors = errors + 1;
      if (cycle == 22 && (PCF !== 32'h54 || InstrF !== 32'h00000013)) errors = errors + 1;
      if (cycle == 65 && InstrF !== 32'h00500113) errors = errors + 1;
      @(posedge clk);
    end
    $display("cycle 22: PC = 0x54, beyond the 21 words of riscvtest -> nop (addi x0,x0,0)");
    $display("cycle 65: PC = 0x100 -> imem reads word a[7:2] = 0 again (00500113)");
    if (errors == 0) $display("PASS tb_step1_extra"); else $display("FAIL tb_step1_extra: %0d errors", errors);
    $finish;
  end
endmodule
