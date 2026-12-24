// ============================================================================
//  Self-checking testbench that repeats the BOARD test tables of Lab 2.
//  It drives only the board pins (SW, KEY, CLOCK_50) of the five Verilog top
//  levels and reads only LEDR, LEDG and HEX, as we do by hand on the DE2.
//  Shorter "second": ex4 CLK_HZ = 1000, ex5 CLK_HZ = 200.
//  Compile:  python make_single_copy.py ../src lab2_all.v
//            iverilog -g2012 -s tb_lab2_board -o board lab2_all.v tb_lab2_board.v
// ============================================================================
`timescale 1ns/1ps
module tb_lab2_board;
  integer err = 0, checks = 0, i, k, n, first, last;
  reg clk = 0; always #10 clk = ~clk;              // 50 MHz

  reg [17:0] SW1, SW2, SW3, SW4, SW5;               // set at 1 ns, see below
  reg [3:0]  KEY3=4'hF, KEY4=4'hF, KEY5=4'hF;
  wire [17:0] LR1, LR2, LR3, LR4, LR5;  wire [8:0] LG1, LG2, LG3, LG4, LG5;
  wire [6:0] A0,A1,A2,A3,A4,A5,A6,A7, B0,B1,B2,B3,B4,B5,B6,B7, C0,C1,C2,C3,C4,C5,C6,C7,
             D0,D1,D2,D3,D4,D5,D6,D7, E0,E1,E2,E3,E4,E5,E6,E7;
  lab2_ex1 x1 (clk, 4'hF, SW1, LR1, LG1, A0,A1,A2,A3,A4,A5,A6,A7);
  lab2_ex2 x2 (clk, 4'hF, SW2, LR2, LG2, B0,B1,B2,B3,B4,B5,B6,B7);
  lab2_ex3 x3 (clk, KEY3, SW3, LR3, LG3, C0,C1,C2,C3,C4,C5,C6,C7);
  lab2_ex4 #(.CLK_HZ(1000)) x4 (clk, KEY4, SW4, LR4, LG4, D0,D1,D2,D3,D4,D5,D6,D7);
  lab2_ex5 #(.CLK_HZ(200))  x5 (clk, KEY5, SW5, LR5, LG5, E0,E1,E2,E3,E4,E5,E6,E7);

  function [7:0] ch(input [6:0] s);                // segment pattern -> character
    case (s)
      7'h40: ch="0"; 7'h79: ch="1"; 7'h24: ch="2"; 7'h30: ch="3"; 7'h19: ch="4"; 7'h12: ch="5";
      7'h02: ch="6"; 7'h78: ch="7"; 7'h00: ch="8"; 7'h10: ch="9"; 7'h08: ch="A"; 7'h03: ch="b";
      7'h46: ch="C"; 7'h21: ch="d"; 7'h06: ch="E"; 7'h0E: ch="F"; 7'h7F: ch="."; default: ch="?";
    endcase
  endfunction
  wire [63:0] hx1 = {ch(A7),ch(A6),ch(A5),ch(A4),ch(A3),ch(A2),ch(A1),ch(A0)};
  wire [63:0] hx4 = {ch(D7),ch(D6),ch(D5),ch(D4),ch(D3),ch(D2),ch(D1),ch(D0)};
  wire [15:0] hx3 = {ch(C1),ch(C0)}, hx5 = {ch(E1),ch(E0)}, sd5 = {ch(E5),ch(E4)};

  task ck(input ok); begin checks = checks + 1; if (ok !== 1'b1) begin err = err + 1; $display("   ^^^ FAIL"); end end endtask

  task t1(input [17:0] s, input [63:0] e);
    begin SW1 = s; #5; $display("Ex1 SW = %h : HEX7..0 = %s", s, hx1); ck(hx1 == e && LR1 == s); #5; end endtask
  task t2(input [3:0] a, b, input [2:0] op, input [3:0] y, input [3:0] nvcz);
    begin SW2 = {7'b0, op, b, a}; #5;
      $display("Ex2 A=%h B=%h op=%b : HEX0 = %s  LEDG3..0 (NVCZ) = %b", a, b, op, ch(B0), LG2[3:0]);
      ck(ch(B0) == ch7(y) && LG2[3:0] == nvcz && ch(B6) == ch7(a) && ch(B4) == ch7(b) && ch(B2) == ch7({1'b0,op})); #5; end endtask
  function [7:0] ch7(input [3:0] v); ch7 = (v < 10) ? "0" + v : (v == 11) ? "b" : (v == 13) ? "d" : "A" + v - 10; endfunction
  task press0; begin KEY3[0] = 0; #40; KEY3[0] = 1; #40; end endtask
  task show3(input integer st, input ok);
    begin $display("Ex3 step %0d : LEDR2..0 = %b  HEX1-0 = %s", st, LR3[2:0], hx3); ck(ok); end endtask
  // ex4 model
  integer sec; reg [63:0] want;
  task mk(input integer s); integer m, r; begin s = s % 3600; m = s / 60; r = s % 60;
    want = {"3017", ch7(m/10), ch7(m%10), ch7(r/10), ch7(r%10)}; end endtask

  reg seen [0:255];
  integer w1, w10;                                 // pulse width of the two ticks
  initial begin
    $dumpfile("board.vcd"); $dumpvars(0, tb_lab2_board);
    // always @(*) runs only when an input CHANGES. An input that is 0 from time 0
    // never changes, so the switches start as x and get their value at 1 ns.
    #1 SW1 = 0; SW2 = 0; SW3 = 0; SW4 = 0; SW5 = 0;
    $display("---- Experiment 1");
    t1(18'h00000, "30170000"); t1(18'h01234, "30171234"); t1(18'h0ABCD, "3017AbCd");
    t1(18'h00F96, "30170F96"); t1(18'h20F96, "3017....");
    $display("---- Experiment 2");
    t2(3,4,0,7,4'b0000); t2(7,1,0,8,4'b1100); t2(9,8,0,1,4'b0110); t2(6,6,1,0,4'b0011);
    t2(3,5,1,14,4'b1000); t2(8,1,1,7,4'b0110); t2(12,10,2,8,4'b1000); t2(12,10,3,14,4'b1000);
    t2(12,10,4,6,4'b0000); t2(5,0,5,10,4'b1000); t2(9,0,6,2,4'b0010); t2(9,0,7,4,4'b0010);
    $display("---- Experiment 3");
    SW3 = 0; KEY3[1] = 0; #40; show3(1, LR3[1] == 0 && hx3 == "00");
    press0; $display("Ex3   KEY0 pressed while KEY1 is held:"); show3(1, LR3[2:1] == 0); KEY3[1] = 1; #40;
    SW3[1] = 1; #40; SW3[0] = 1; #40; ck(LR3[2:0] == 3'b001); SW3[0] = 0; #40; ck(LR3[2:0] == 3'b000);
    SW3[0] = 1; #40; show3(2, LR3[2:0] == 3'b001);
    SW3[1] = 0; #40; SW3[0] = 0; #40; show3(3, LR3[2:0] == 3'b001);
    SW3[0] = 1; #40; press0; show3(4, LR3[2:0] == 3'b111);
    SW3[0] = 0; #40; show3(5, LR3[2:0] == 3'b111);
    SW3[0] = 1; #40; press0; KEY3[1] = 0; #40; show3(6, LR3[2:0] == 3'b101);
    press0; show3(7, LR3[2:0] == 3'b001); KEY3[1] = 1; #40;
    SW3[17:10] = 8'hA5; #40; press0; show3(8, hx3 == "00" && LR3[17:10] == 0);
    SW3[2] = 1; #40; press0; show3(9, hx3 == "A5" && LR3[17:10] == 8'hA5);

    $display("---- Experiment 4 (1 s = 1000 clocks)");
    KEY4[3] = 0; #100; @(negedge clk) KEY4[3] = 1; SW4[0] = 1;
    for (sec = 0; sec <= 3; sec = sec + 1) begin
      mk(sec); $display("Ex4 step 1 : t = %0d s  %s  LEDG0 = %b", sec, hx4, LG4[0]); ck(hx4 == want && LG4[0] == sec[0]);
      if (sec == 0) begin repeat (1001) @(negedge clk); end else repeat (1000) @(negedge clk);
    end
    $dumpoff;
    repeat (56*1000) @(negedge clk); mk(60);
    $display("Ex4 step 2 : t = 60 s  %s", hx4); ck(hx4 == want);
    SW4[0] = 0; repeat (10000) @(negedge clk);
    $display("Ex4 step 3 : stopped for 10 s  %s", hx4); ck(hx4 == want);
    SW4[0] = 1; repeat (1000) @(negedge clk); mk(61); $display("Ex4 step 3 : run again, 1 s later  %s", hx4); ck(hx4 == want);
    k = LG4[0]; SW4[0] = 0; KEY4[0] = 0; repeat (2) @(negedge clk); KEY4[0] = 1;
    $display("Ex4 step 4 : KEY0  %s  (LEDG0 keeps %b)", hx4, LG4[0]); ck(hx4 == "30170000" && LG4[0] == k);
    // fast mode: every one of the 3600 display values
    SW4[17] = 1; @(posedge x4.tick_100hz); @(negedge clk); SW4[0] = 0; @(negedge clk); SW4[0] = 1;
    first = err;
    for (n = 0; n <= 3600; n = n + 1) begin
      if (n == 57 || n == 3597) $dumpon; if (n == 62) $dumpoff;
      mk(n); if (hx4 != want) begin err = err + 1; if (err < 5) $display("Ex4 %0d: %s want %s", n, hx4, want); end checks = checks + 1;
      if (n == 59 || n == 60 || n == 3599 || n == 3600) $display("Ex4 step 5 : count %0d  %s", n, hx4);
      if (n < 3600) repeat (10) @(negedge clk);
    end
    $display("Ex4 step 5 : 3601 display values checked, wrong = %0d", err - first);
    SW4[0] = 0; w1 = 0; w10 = 0;
    repeat (10000) begin @(negedge clk); w1 = w1 + x4.tick_1hz; w10 = w10 + x4.tick_100hz; end
    $display("Ex4 ticks  : in 10000 clocks tick_1hz is 1 for %0d clocks, tick_100hz for %0d", w1, w10); ck(w1 == 10 && w10 == 1000);

    $display("---- Experiment 5 (1 s = 200 clocks)");
    $dumpon;
    KEY5[3] = 0; #100; @(negedge clk) KEY5[3] = 1;
    $display("Ex5 step 1 : LEDR = %h  LFSR = %s", LR5, hx5); ck(LR5 == 1 && hx5 == "01");
    // LEDs: speeds, one-hot, turning points
    for (k = 0; k < 4; k = k + 1) begin : speed
      reg [17:0] p; integer steps, bad, lo, hi;
      SW5[1:0] = k; steps = 0; bad = 0; lo = 0; hi = 0; @(LR5); @(negedge clk); p = LR5;
      repeat (2000) begin @(negedge clk);
        if ($countones(LR5) != 1) bad = bad + 1;
        if (LR5 != p) begin steps = steps + 1; if (!(LR5 == p << 1 || LR5 == p >> 1)) bad = bad + 1;
          if (LR5[0]) lo = lo + 1; if (LR5[17]) hi = hi + 1; end
        p = LR5; end
      $display("Ex5 step 2 : SW1-0 = %b  %0d steps in 10 s = %0d steps/s, LEDR17 reached %0d x, LEDR0 %0d x, bad clocks %0d",
               k[1:0], steps, steps/10, hi, lo, bad);
      ck(steps/10 == (k==0?2:k==1?5:k==2?10:20) && bad == 0);
    end
    SW5[2] = 1; $write("Ex5 step 3 : LFSR = %s", hx5);
    for (i = 0; i < 256; i = i + 1) seen[i] = 0;
    n = 0; first = 1;
    while (n < 255) begin
      seen[x5.rnd] = 1; if (x5.rnd == 0) first = 0;
      @(x5.rnd); #1; n = n + 1; if (n < 12) $write(" %s", hx5);
    end
    k = 0; for (i = 0; i < 256; i = i + 1) k = k + seen[i];
    $display("\nEx5 step 3 : after 255 steps LFSR = %s, different values = %0d, 00 seen = %0d", hx5, k, seen[0]); ck(hx5 == "01" && k == 255 && first);
    repeat (5) @(x5.rnd); #1; SW5[2] = 0; @(negedge clk) KEY5[1] = 0; repeat (2) @(negedge clk); KEY5[1] = 1;
    $display("Ex5 step 4 : seed on HEX5-4 = %s, KEY1 -> LFSR = %s", sd5, hx5); ck(sd5 == "00" && hx5 == "01");
    SW5[17:10] = 8'hB8; @(negedge clk) KEY5[1] = 0; repeat (2) @(negedge clk); KEY5[1] = 1;
    $write("Ex5 step 5 : seed on HEX5-4 = %s, KEY1 -> LFSR = %s", sd5, hx5); ck(sd5 == "b8" && hx5 == "b8");
    SW5[2] = 1; k = 0; repeat (300) begin @(x5.rnd); #1; k = k + 1; if (k < 6) $write(" %s", hx5); if (x5.rnd == 0) first = 0; end
    $display("\nEx5 step 5 : 300 steps from b8, 00 seen = %0d", !first); ck(first);
    $display("RESULT: %0d checks, %0d errors -> %s", checks, err, err ? "FAIL" : "PASS");
    $finish;
  end
endmodule
