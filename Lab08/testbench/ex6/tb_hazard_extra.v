`timescale 1ns/1ps
// tb_hazard_extra: Lab Exercise 6, extra checks
//   Part 1: 20000 random vectors compared with the equations of the lecture (Home Exercise 6)
//   Part 2: the situations of the check questions
module tb_hazard_extra;
  reg  [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW;
  reg        PCSrcE, ResultSrcE0, RegWriteM, RegWriteW;
  wire [1:0] ForwardAE, ForwardBE;
  wire       StallF, StallD, FlushD, FlushE;
  reg  [1:0] fa, fb;
  reg        lws;
  integer    i, errors = 0;

  hazard dut(Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW, PCSrcE, ResultSrcE0, RegWriteM, RegWriteW,
             ForwardAE, ForwardBE, StallF, StallD, FlushD, FlushE);

  // reference model written directly from the lecture equations
  task refmodel;
    begin
      if      (Rs1E != 0 && Rs1E == RdM && RegWriteM) fa = 2'b10;
      else if (Rs1E != 0 && Rs1E == RdW && RegWriteW) fa = 2'b01;
      else                                            fa = 2'b00;
      if      (Rs2E != 0 && Rs2E == RdM && RegWriteM) fb = 2'b10;
      else if (Rs2E != 0 && Rs2E == RdW && RegWriteW) fb = 2'b01;
      else                                            fb = 2'b00;
      lws = ResultSrcE0 & ((Rs1D == RdE) | (Rs2D == RdE));
    end
  endtask

  task show(input [8*44-1:0] name);
    $display("     %s FAE=%b FBE=%b StallF=%b StallD=%b FlushD=%b FlushE=%b",
             name, ForwardAE, ForwardBE, StallF, StallD, FlushD, FlushE);
  endtask

  initial begin
    $display("--- Part 1: 20000 random vectors against the lecture equations ---");
    for (i = 0; i < 20000; i = i + 1) begin
      // small register numbers (0..7) so that matches happen often
      Rs1D = $random & 7; Rs2D = $random & 7; Rs1E = $random & 7; Rs2E = $random & 7;
      RdE  = $random & 7; RdM  = $random & 7; RdW  = $random & 7;
      {PCSrcE, ResultSrcE0, RegWriteM, RegWriteW} = $random;
      #1 refmodel;
      if ({ForwardAE, ForwardBE, StallF, StallD, FlushD, FlushE} !==
          {fa, fb, lws, lws, PCSrcE, lws | PCSrcE}) begin
        errors = errors + 1;
        if (errors <= 5) $display("FAIL vector %0d", i);
      end
    end
    $display("     %0d vectors, %0d errors", i, errors);

    $display("--- Part 2: check questions ---");
    // Q1: lw x0,0(x1) in Execute, addi x5,x0,1 in Decode (Rs1D = 0 = RdE): unnecessary stall
    {Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW} = {5'd0, 5'd1, 5'd1, 5'd0, 5'd0, 5'd0, 5'd0};
    {PCSrcE, ResultSrcE0, RegWriteM, RegWriteW} = 4'b0100; #1;
    show("Q1 lw x0 in E, addi x5,x0,1 in D:");
    // Q2: addi x6,x2,5 in Decode; its "rs2" field (imm bits 24:20) = 5 = RdE of lw x5
    {Rs1D, Rs2D, RdE} = {5'd2, 5'd5, 5'd5}; ResultSrcE0 = 1; #1;
    show("Q2 lw x5 in E, addi x6,x2,5 (rs2 field=5):");
    // Q3: taken branch in Execute (PCSrcE = 1): flush D and E, no stall
    {Rs1D, Rs2D, RdE} = {5'd1, 5'd2, 5'd0}; {PCSrcE, ResultSrcE0} = 2'b10; #1;
    show("Q3 taken beq in E:");
    // Q4: stall and flush together needs lw (ResultSrcE0=1) and PCSrcE=1 in E at the same time
    {Rs1D, RdE} = {5'd5, 5'd5}; {PCSrcE, ResultSrcE0} = 2'b11; #1;
    show("Q4 impossible: lw and PCSrcE=1 both in E:");
    if (errors == 0) $display("PASS tb_hazard_extra"); else $display("FAIL tb_hazard_extra: %0d errors", errors);
    $finish;
  end
endmodule
