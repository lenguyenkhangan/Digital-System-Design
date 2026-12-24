// tb_board_steps: single step of memfile.asm on the board top level lab8_top (ex5_fpga version)
//   part 1: one KEY0 press per instruction; PC, LEDR[11:0] and LEDG[8] are compared with the
//           expected LED table (16 rows), then PASS LED and memory word 21
//   part 2: what happens after address 0x44 (empty words 0x00000000, PC wrap at 64 words)
//   part 3: the Fibonacci program: words 0..15, $s0 and the instruction counter
//   run (in the folder of ex5_fpga):  iverilog -g2005 -o sim *.v tb_board_steps.v && vvp sim
`timescale 1ns/1ps
module tb_board_steps;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'b1111;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer errors = 0, checks = 0, i, a, b, t;
  reg  [19:0] row [0:15];                      // {pc[7:0], alucontrol[2:0], ctrl[8:0]}
  lab8_top #(.N_SLOW(8), .N_FAST(2)) dut
    (.CLOCK_50(CLOCK_50), .KEY(KEY), .SW(SW), .LEDR(LEDR), .LEDG(LEDG),
     .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3), .HEX4(HEX4), .HEX5(HEX5), .HEX6(HEX6), .HEX7(HEX7));
  always #10 CLOCK_50 = ~CLOCK_50;             // 50 MHz
  task press(input integer k); begin
    KEY[k] = 0; repeat (5) @(posedge CLOCK_50); KEY[k] = 1; repeat (5) @(posedge CLOCK_50); #1;
  end endtask
  task check(input [8*28-1:0] what, input [31:0] got, input [31:0] exp); begin
    checks = checks + 1;
    if (got !== exp) begin $display("ERROR %0s = %h, expected %h", what, got, exp); errors = errors + 1; end
  end endtask
  initial begin
    $dumpfile("board_steps.vcd"); $dumpvars(0, tb_board_steps);
    //          PC      ALU   PCSrc Zero Jump Branch M2R MemW ALUSrc RegDst RegW
    row[ 0] = {8'h00, 3'b010, 9'b000000101};  row[ 1] = {8'h04, 3'b010, 9'b000000101};
    row[ 2] = {8'h08, 3'b010, 9'b000000101};  row[ 3] = {8'h0c, 3'b001, 9'b000000011};
    row[ 4] = {8'h10, 3'b000, 9'b000000011};  row[ 5] = {8'h14, 3'b010, 9'b000000011};
    row[ 6] = {8'h18, 3'b110, 9'b000100000};  row[ 7] = {8'h1c, 3'b111, 9'b010000011};
    row[ 8] = {8'h20, 3'b110, 9'b110100000};  row[ 9] = {8'h28, 3'b111, 9'b000000011};
    row[10] = {8'h2c, 3'b010, 9'b000000011};  row[11] = {8'h30, 3'b110, 9'b000000011};
    row[12] = {8'h34, 3'b010, 9'b000001100};  row[13] = {8'h38, 3'b010, 9'b000010101};
    row[14] = {8'h3c, 3'b010, 9'b011000000};  row[15] = {8'h44, 3'b010, 9'b000001100};
    // ---- part 1
    press(1);
    $display("step  PC   LEDR[11:9]  LEDR[8:0]   LEDG8  LEDG0");
    for (i = 0; i < 16; i = i + 1) begin
      $display("%3d   %h      %b    %b      %b      %b", i, dut.pc[7:0], LEDR[11:9], LEDR[8:0], LEDG[8], LEDG[0]);
      check("PC", dut.show, row[i][19:12]);
      check("LEDR[11:0]", LEDR[11:0], row[i][11:0]);
      check("LEDG8 (odd number of steps)", LEDG[8], i % 2);
      check("PASS LED before the last step", LEDG[0], 0);
      press(0);
    end
    check("PASS LED", LEDG[0], 1);
    SW[4:0] = 5; SW[15:13] = 4; #1; check("$5", dut.show, 11);
    SW[4:0] = 7; #1;                check("$7", dut.show, 7);
    SW[15:13] = 5; SW[10:5] = 21; #1; check("mem word 21", dut.show, 7);
    $display("after 16 steps: PC=%h  LEDG0=%b  mem word 21=%h", dut.pc, LEDG[0], dut.show);
    // ---- part 2
    SW[17:16] = 2'b11; SW[15:13] = 0;
    while (dut.pc !== 32'h100) @(negedge CLOCK_50);
    $display("after 0x44: instr=00000000 is executed %0d times, then PC=%h reads word %0d: instr=%h",
             dut.count - 16, dut.pc, dut.pc[7:2], dut.instr);
    check("instr at PC=0x100", dut.instr, 32'h20020005);
    check("$7 not changed", dut.cpu.dp.rf.rf[7], 7);
    // ---- part 3
    SW[12] = 1; press(1);
    while (LEDG[7] !== 1) @(negedge CLOCK_50);     // sampled mid-cycle: no zero-time glitches
    $display("fib: LEDG7 on, instructions executed before the first 'j end' = %0d (0x%h)", dut.count, dut.count[7:0]);
    check("count", dut.count, 118);
    a = 0; b = 1; SW[15:13] = 5;
    for (i = 0; i < 16; i = i + 1) begin       // F(0) .. F(15)
      SW[10:5] = i; #1; check("Fibonacci word", dut.show, a); t = a + b; a = b; b = t;
    end
    $display("fib: word 15 = %h, HEX3..0 = %b %b %b %b", dut.show, HEX3, HEX2, HEX1, HEX0);
    SW[15:13] = 4; SW[4:0] = 16; #1; check("$s0", dut.show, 987);
    $display("fib: $s0 = %h", dut.show);
    $display("board_steps: %0d checks, %0d errors -> %s", checks, errors, errors ? "FAIL" : "PASS");
    $finish;
  end
  initial begin #200000; $display("Timeout -> FAIL"); $finish; end
endmodule
