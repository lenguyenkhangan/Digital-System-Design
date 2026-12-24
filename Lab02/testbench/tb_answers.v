// Self-checking test of answers.v
`timescale 1ns/1ps
module tb_answers;
  reg clk = 0; always #10 clk = ~clk;
  reg rst_n = 0; integer err = 0, i, j, k;
  // ---- alu_n: N = 4 against alu4, N = 8 against signed arithmetic
  reg [3:0] a4, b4; reg [2:0] op; reg [7:0] a8, b8;
  wire [3:0] y4, y4n; wire [3:0] f4, f4n, f8; wire [7:0] y8;
  alu4        r (a4, b4, op, y4,  f4[1],  f4[2],  f4[0],  f4[3]);
  alu_n #(4)  u4(a4, b4, op, y4n, f4n[1], f4n[2], f4n[0], f4n[3]);
  alu_n #(8)  u8(a8, b8, op, y8,  f8[1],  f8[2],  f8[0],  f8[3]);
  // ---- carry with and without en
  reg tick = 0; wire [3:0] g0, g1, b0, b1; wire cg, cb;
  bcd_counter     #(9) good0 (clk, rst_n, 1'b0, tick, g0, cg);
  bcd_counter     #(5) good1 (clk, rst_n, 1'b0, cg,   g1, );
  bcd_counter_bad #(9) bad0  (clk, rst_n, 1'b0, tick, b0, cb);
  bcd_counter     #(5) bad1  (clk, rst_n, 1'b0, cb,   b1, );
  // ---- hours, LFSR taps, die
  reg hen = 0; wire [3:0] h1, h0; hour_counter hc (clk, rst_n, 1'b0, hen, h1, h0);
  reg ld = 0; reg [7:0] sd = 1; wire [7:0] q76; lfsr_76 l7 (clk, rst_n, sd, ld, q76);
  reg len = 0; wire [7:0] rnd; lfsr8 l8 (clk, rst_n, len, 1'b0, 8'h01, rnd);
  reg key_n = 1; wire [2:0] face; die d1 (clk, rst_n, key_n, rnd, face);
  integer cnt [0:7]; reg [2:0] keep; reg seen [0:255]; integer s;
  initial begin
    $dumpfile("answers.vcd"); $dumpvars(0, tb_answers);
    #5; #20 @(negedge clk) rst_n = 1;
    for (i = 0; i < 60; i = i + 1) @(posedge clk) tick <= (i % 4 == 3);
    @(posedge clk) tick <= 0; @(negedge clk); $display("Ex4 Q4 : 15 ticks: with en -> %0d%0d,  without en -> %0d%0d", g1, g0, b1, b0);
    if (g1 != 1 || g0 != 5) err = err + 1;
    $dumpoff;
    for (i = 0; i < 2048; i = i + 1) begin {op, b4, a4} = i; #1; if (y4 !== y4n || f4 !== f4n) err = err + 1; end
    $display("Ex2 Q4 : alu_n #(4) = alu4 for 2048 inputs, errors = %0d", err);
    for (k = 0; k < 2; k = k + 1) for (i = -128; i < 128; i = i + 1) for (j = -128; j < 128; j = j + 1) begin
      op = k; a8 = i; b8 = j; #1; s = k ? i - j : i + j;
      if (f8[2] !== (s > 127 || s < -128) || y8 !== s[7:0]) err = err + 1; end
    $display("Ex2 Q4 : alu_n #(8) ADD and SUB, 131072 inputs, errors = %0d", err);
    @(negedge clk) hen = 1; k = 0;
    for (i = 0; i < 48; i = i + 1) begin if (h1 * 10 + h0 != i % 24) k = k + 1; if (i == 23 || i == 24) $display("Ex4 Q3 : hour %0d -> %0d%0d", i, h1, h0); @(negedge clk); end
    err = err + k; hen = 0; $display("Ex4 Q3 : 48 hours checked, errors = %0d", k);
    // period of the wrong taps from several seeds
    for (i = 0; i < 256; i = i + 1) seen[i] = 0;
    for (i = 1; i < 256; i = i + 1) if (!seen[i]) begin
      sd = i; ld = 1; @(negedge clk) ld = 0; k = 0;
      begin : loop forever begin seen[q76] = 1; @(negedge clk) k = k + 1; if (q76 == sd) disable loop; end end
      $display("Ex5 Q2 : taps q7^q6, seed %h -> period %0d", sd, k);
    end
    // die: key held for one full LFSR period
    for (i = 0; i < 8; i = i + 1) cnt[i] = 0;
    len = 1; @(negedge clk) key_n = 0;
    for (i = 0; i < 255; i = i + 1) begin if (rnd[2:0] != 0 && rnd[2:0] != 7) begin keep = rnd[2:0]; cnt[keep] = cnt[keep] + 1; end
      @(negedge clk); if (face !== keep && i > 5) err = err + 1; end
    key_n = 1; keep = face; repeat (50) @(negedge clk); if (face !== keep) err = err + 1;
    $display("Ex5 Q3 : in 255 LFSR steps faces 1..6 are taken %0d %0d %0d %0d %0d %0d times", cnt[1], cnt[2], cnt[3], cnt[4], cnt[5], cnt[6]);
    $display("Ex5 Q3 : KEY2 released, face %0d stays", face);
    $display("RESULT: %0d errors -> %s", err, err ? "FAIL" : "PASS"); $finish;
  end
endmodule
