// controller: pipelined control unit
//   Decode   : main decoder and ALU decoder; PCSrcD = (beq and equal) or (bne and not equal)
//              BranchD = beq or bne, so the hazard unit stalls for both
//   Execute  : floprc control register (cleared by FlushE -> bubble)
//   Memory   : flopr control register
//   Writeback: flopr control register
module controller (input        clk, reset,
                   input  [5:0] opD, functD,
                   input        EqualD,
                   output       PCSrcD, BranchD, JumpD,
                   input        FlushE,
                   output       MemtoRegE, ALUSrcE, RegDstE, RegWriteE,
                   output [2:0] ALUControlE,
                   output       MemtoRegM, MemWriteM, RegWriteM,
                   output       MemtoRegW, RegWriteW);
  wire [1:0] ALUOpD;
  wire       MemtoRegD, MemWriteD, ALUSrcD, RegDstD, RegWriteD;
  wire [2:0] ALUControlD;
  wire       MemWriteE;
  wire       BeqD, BneD;

  // Decode stage
  maindec md(opD, MemtoRegD, MemWriteD, BeqD, ALUSrcD, RegDstD, RegWriteD, JumpD, BneD, ALUOpD);
  aludec  ad(functD, ALUOpD, ALUControlD);
  assign BranchD = BeqD | BneD;                          // stalls and forwarding
  assign PCSrcD  = (BeqD & EqualD) | (BneD & ~EqualD);   // branch decision

  // Execute stage control register
  floprc #(8) regE(clk, reset, FlushE,
                   {MemtoRegD, MemWriteD, ALUSrcD, RegDstD, RegWriteD, ALUControlD},
                   {MemtoRegE, MemWriteE, ALUSrcE, RegDstE, RegWriteE, ALUControlE});
  // Memory stage control register
  flopr #(3) regM(clk, reset,
                  {MemtoRegE, MemWriteE, RegWriteE},
                  {MemtoRegM, MemWriteM, RegWriteM});
  // Writeback stage control register
  flopr #(2) regW(clk, reset,
                  {MemtoRegM, RegWriteM},
                  {MemtoRegW, RegWriteW});
endmodule
