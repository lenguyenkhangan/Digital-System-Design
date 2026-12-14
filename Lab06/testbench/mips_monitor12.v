// mips_monitor12: protocol checker (assertions) + FSM coverage, Lab 12 version with BNE
//   13 states S0..S12 (S12 = BNEEX), 19 transitions (17 + S1->S12 + S12->S0)
//   new assertions A7..A9 check the new control signal bne
module mips_monitor12 (input        clk, reset,
                       input [3:0]  state,
                       input [31:0] pc, instr,
                       input        pcen, irwrite, regwrite, memwrite,
                       input        branch, bne, zero);
  integer errors = 0, i, j;
  integer visits [0:15];
  integer trans  [0:15][0:15];
  integer bne_taken = 0, bne_not = 0;
  reg [3:0]  prev_state;
  reg [31:0] prev_pc, prev_instr;
  reg        prev_pcen, prev_irwrite, started = 0;
  initial for (i = 0; i < 16; i = i + 1) begin
    visits[i] = 0; for (j = 0; j < 16; j = j + 1) trans[i][j] = 0;
  end
  task fail(input [8*40-1:0] msg);
    begin $display("ASSERTION FAILED at %0t: %0s (state S%0d)", $time, msg, state); errors = errors + 1; end
  endtask
  always @(negedge clk) if (!reset) begin
    // A1..A4: control signals only in the right states
    if (^state === 1'bx)                                     fail("state is x");
    if (state > 12)                                          fail("illegal state > S12");
    if (memwrite && state != 5)                              fail("MemWrite outside S5");
    if (regwrite && state != 4 && state != 7 && state != 10) fail("RegWrite outside S4/S7/S10");
    if (irwrite && state != 0)                               fail("IRWrite outside S0");
    // A5, A6: registers with enable must HOLD when the enable was 0
    if (started && !prev_irwrite && instr !== prev_instr)    fail("IR changed without IRWrite");
    if (started && !prev_pcen && pc !== prev_pc)             fail("PC changed without PCEn");
    // A7..A9 (Lab 12): the new control signal bne
    if (bne && state != 12)                                  fail("bne outside S12");
    if (branch && state != 8)                                fail("Branch outside S8");
    if (state == 12 && pcen !== ~zero)                       fail("S12: PCEn != ~Zero");
    if (state == 12) begin
      if (zero) bne_not = bne_not + 1; else bne_taken = bne_taken + 1;
    end
    // coverage
    visits[state] = visits[state] + 1;
    if (started) trans[prev_state][state] = trans[prev_state][state] + 1;
    prev_state = state; prev_pc = pc; prev_instr = instr;
    prev_pcen = pcen; prev_irwrite = irwrite; started = 1;
  end
  task report;
    integer ns, nt;
    begin
      ns = 0; nt = 0;
      $display("FSM coverage: state visits S0..S12:");
      for (i = 0; i < 13; i = i + 1) begin
        $write(" S%0d:%0d", i, visits[i]); if (visits[i] > 0) ns = ns + 1;
      end
      $display("");
      for (i = 0; i < 13; i = i + 1) for (j = 0; j < 13; j = j + 1) if (trans[i][j] > 0) nt = nt + 1;
      $display("states covered %0d/13, transitions covered %0d/19", ns, nt);
      $display("new state S12 BNEEX visited %0d times: bne taken %0d, not taken %0d",
               visits[12], bne_taken, bne_not);
    end
  endtask
endmodule
