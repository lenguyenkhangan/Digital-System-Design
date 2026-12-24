`timescale 1ns/1ps
// tb_ext_units: unit test of the EXTENDED decoder and controller (Lab Exercise 18, check question 3)
//   part 1: main decoder rows of beq/bne and jalr
//   part 2: controller with beq, bne and jalr in Execute, for ZeroE = 0 and ZeroE = 1
//   compile with src/floprc.v src/flopr.v src/aludec.v ext/maindec.v ext/controller.v
module tb_ext_units;
  reg         clk = 0, reset = 1, FlushE = 0, ZeroE = 0;
  reg  [31:0] instrD = 32'h00000013;
  wire [1:0]  ImmSrcD, ResultSrcW;
  wire        PCSrcE, JalrE, ALUSrcE, ResultSrcE0, MemWriteM, RegWriteM, RegWriteW;
  wire [2:0]  ALUControlE;
  integer     errors = 0, checks = 0;

  reg  [6:0]  op;
  wire [1:0]  rs, is, ao;
  wire        mw, br, as, rw, j;
  maindec md(op, rs, mw, br, as, rw, j, is, ao);

  controller c(clk, reset, instrD[6:0], instrD[14:12], instrD[30], ImmSrcD, FlushE, ZeroE,
               PCSrcE, JalrE, ALUControlE, ALUSrcE, ResultSrcE0, MemWriteM, RegWriteM,
               RegWriteW, ResultSrcW);
  always #5 clk = ~clk;

  task dec(input [6:0] o, input [10:0] exp, input [8*8-1:0] name);
    begin
      op = o; #1; checks = checks + 1;
      if ({rw, is, as, mw, rs, br, ao, j} !== exp) begin errors = errors + 1; $write("FAIL "); end
      else $write("ok   ");
      $display("%s controls=%b_%b_%b_%b_%b_%b_%b_%b", name, rw, is, as, mw, rs, br, ao, j);
    end
  endtask

  // put one instruction into Execute, then look at PCSrcE and JalrE for the given ZeroE
  task exe(input [31:0] ins, input z, input pcs, input jr, input [8*8-1:0] name);
    begin
      @(negedge clk) instrD = ins;
      @(negedge clk) begin instrD = 32'h00000013; ZeroE = z; end
      #1 checks = checks + 1;
      if (PCSrcE !== pcs || JalrE !== jr) begin errors = errors + 1; $write("FAIL "); end
      else $write("ok   ");
      $display("%s in Execute, ZeroE=%b : PCSrcE=%b JalrE=%b", name, z, PCSrcE, JalrE);
    end
  endtask

  initial begin
    dec(7'b1100011, 11'b0_10_0_0_00_1_01_0, "beq/bne ");
    dec(7'b1100111, 11'b1_00_1_0_10_0_00_1, "jalr    ");
    #12 reset = 0;
    exe(32'h00208463, 1'b0, 1'b0, 1'b0, "beq     ");   // beq x1,x2,+8
    exe(32'h00208463, 1'b1, 1'b1, 1'b0, "beq     ");
    exe(32'h00209463, 1'b0, 1'b1, 1'b0, "bne     ");   // bne x1,x2,+8
    exe(32'h00209463, 1'b1, 1'b0, 1'b0, "bne     ");
    exe(32'h00008067, 1'b0, 1'b1, 1'b1, "jalr    ");   // jalr x0,0(x1)
    exe(32'h008000EF, 1'b0, 1'b1, 1'b0, "jal     ");   // jal x1,+8
    if (errors == 0) $display("PASS tb_ext_units : %0d checks", checks);
    else             $display("FAIL tb_ext_units : %0d errors", errors);
    $finish;
  end
endmodule
