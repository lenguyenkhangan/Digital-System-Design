// tb_board_tables.v : replays the board test tables of Lab 4 on the real top levels.
// Switches and keys are driven as on the DE2 kit; the HEX segments are decoded back to numbers.
// One experiment per run, for example (from the testbench/ folder):
//   iverilog -g2005 -DEX9 -s tb_board_tables -o t.vvp tb_board_tables.v ../src/ex9/lab4_ex9.v && vvp -n t.vvp
// EX4 and EX5 need lab4_prog.dat in the folder where vvp is started.
// EX10 has a 21 ms debounce filter, so each key press is 1.1 million clocks (about 1 minute of run time).
`timescale 1ns/1ps
`ifdef EX10
  `define HOLD 1100000
`else
  `define HOLD 8
`endif
module tb_board_tables;
  reg         clk = 0;
  reg  [3:0]  KEY = 4'b1111;
  reg  [17:0] SW  = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  h0, h1, h2, h3, h4, h5, h6, h7;
  integer rows = 0, errors = 0, i;
  always #10 clk = ~clk;                               // 50 MHz

`ifdef EX1
  lab4_ex1 dut
`elsif EX2
  lab4_ex2 dut
`elsif EX3
  lab4_ex3 dut
  `define TICK
`elsif EX4
  lab4_ex4 dut
`elsif EX5
  lab4_ex5 dut
  `define TICK
`elsif EX6
  lab4_ex6 dut
`elsif EX7
  lab4_ex7 dut
`elsif EX8
  lab4_ex8 dut
`elsif EX9
  lab4_ex9 dut
`elsif EX10
  lab4_e10_top dut
`endif
    (.CLOCK_50(clk), .KEY(KEY), .SW(SW), .LEDR(LEDR), .LEDG(LEDG), .HEX0(h0), .HEX1(h1),
     .HEX2(h2), .HEX3(h3), .HEX4(h4), .HEX5(h5), .HEX6(h6), .HEX7(h7));
`ifdef TICK
  defparam dut.tg.COUNT = 50;                          // the 1 s tick is 50 clocks here
`endif

  function [3:0] dec(input [6:0] s);                   // segments -> hex digit
    case (s)
      7'h40: dec=0;  7'h79: dec=1;  7'h24: dec=2;  7'h30: dec=3;  7'h19: dec=4;  7'h12: dec=5;
      7'h02: dec=6;  7'h78: dec=7;  7'h00: dec=8;  7'h10: dec=9;  7'h08: dec=10; 7'h03: dec=11;
      7'h46: dec=12; 7'h21: dec=13; 7'h06: dec=14; 7'h0E: dec=15; default: dec=4'bx;
    endcase
  endfunction
  wire [31:0] hex = {dec(h7),dec(h6),dec(h5),dec(h4),dec(h3),dec(h2),dec(h1),dec(h0)};

  task press(input integer k); begin
    KEY[k] = 0; repeat (`HOLD) @(negedge clk);
    KEY[k] = 1; repeat (`HOLD) @(negedge clk);
  end endtask
  task row(input [8*34-1:0] what, input [31:0] e, input g); begin   // g = expected LEDG0
    #3 rows = rows + 1;
    if (hex !== e || LEDG[0] !== g) errors = errors + 1;
    $display("%s  %0s  SW=%h HEX=%h LEDG0=%b", (hex === e && LEDG[0] === g) ? "ok   " : "ERROR", what, SW, hex, LEDG[0]);
  end endtask

  initial begin
    repeat (4) @(negedge clk);
`ifdef EX1
    press(1);                              row("reset with KEY1", 32'h0, 0);
    SW = 18'h00400; #200;                  row("SW set, no KEY0", 32'h0, 0);
    press(0);                              row("KEY0", 32'h400, 0);
    SW = 18'h3FFFF; #200;                  row("SW changed, wait", 32'h400, 0);
    press(0);                              row("KEY0", 32'h3FFFF, 0);
    KEY[0] = 0; repeat (20) @(negedge clk); row("KEY0 held", 32'h3FFFF, 1);
    SW = 18'h00001; repeat (500) @(negedge clk); row("KEY0 still held, SW changed", 32'h3FFFF, 1);
    KEY[0] = 1; repeat (8) @(negedge clk);
    press(1);                              row("reset with KEY1", 32'h0, 0);
`elsif EX2
    SW = 18'h00507; row("5 + 7", 32'h0507000C, 0);       SW[17] = 1; row("5 + 7, upper half", 32'h05070000, 0);
    SW = 18'h07F01; row("127 + 1", 32'h7F010080, 0);     SW[17] = 1; row("127 + 1, upper half", 32'h7F010000, 0);
    SW = 18'h0FF01; row("-1 + 1", 32'hFF010000, 0);      SW[17] = 1; row("-1 + 1, upper half", 32'hFF010000, 0);
    SW = 18'h080FF; row("-128 - 1", 32'h80FFFF7F, 0);    SW[17] = 1; row("-128 - 1, upper half", 32'h80FFFFFF, 0);
    SW = 18'h06464; row("100 + 100", 32'h646400C8, 0);   SW[17] = 1; row("100 + 100, upper half", 32'h64640000, 0);
    SW = 18'h0CE14; row("-50 + 20", 32'hCE14FFE2, 0);    SW[17] = 1; row("-50 + 20, upper half", 32'hCE14FFFF, 0);
`elsif EX3
    press(1);                              row("reset", 32'h00000004, 0);
    press(0);                              row("1 step", 32'h00040008, 1);
    press(0); press(0); press(0);          row("3 more steps", 32'h00100014, 0);
    SW[17] = 1; repeat (500) @(negedge clk); SW[17] = 0;
                                           row("run for 10 ticks", 32'h0038003C, 0);
    press(1);                              row("reset", 32'h00000004, 0);
`elsif EX4
    SW = 0;  row("word 0",  32'h20080020, 0);   SW = 1;  row("word 1",  32'h20090037, 0);
    SW = 2;  row("word 2",  32'h01098024, 0);   SW = 4;  row("word 4",  32'hAC100004, 0);
    SW = 8;  row("word 8",  32'h12320009, 0);   SW = 10; row("word 10", 32'h32320048, 0);
    SW = 14; row("word 14", 32'h0251A02A, 0);   SW = 17; row("word 17", 32'h0800000E, 0);
    SW = 31; row("word 31", 32'h0800001F, 0);   SW = 40; row("word 40", 32'h00000000, 0);
`elsif EX5
    press(1);                              row("reset", 32'h20080020, 0);
    repeat (4) press(0);                   row("4 steps: sw", 32'hAC100004, 0);
    SW[16] = 1;                            row("SW16 = 1: pc", 32'h00000010, 0);
    SW[16] = 0; repeat (4) press(0);       row("pc = 20: beq", 32'h12320009, 0);
    press(0);                              row("1 step: lw, no branch", 32'h8C110004, 0);
    press(1); SW[17] = 1; repeat (64*50) @(negedge clk); SW[17] = 0;
                                           row("after 64 ticks: word 0 again", 32'h20080020, 0);
    SW[16] = 1;                            row("SW16 = 1: pc", 32'h00000100, 0);
`elsif EX6
    SW = 18'h00005; row("0005", 32'h00000005, 0);    SW[17] = 1; row("0005 << 2", 32'h00000014, 0);
    SW = 18'h00044; row("0044", 32'h00000044, 0);    SW[17] = 1; row("0044 << 2", 32'h00000110, 0);
    SW = 18'h07FFF; row("7FFF", 32'h00007FFF, 0);    SW[17] = 1; row("7FFF << 2", 32'h0001FFFC, 0);
    SW = 18'h08000; row("8000", 32'hFFFF8000, 0);    SW[17] = 1; row("8000 << 2", 32'hFFFE0000, 0);
    SW = 18'h0FFF7; row("FFF7", 32'hFFFFFFF7, 0);    SW[17] = 1; row("FFF7 << 2", 32'hFFFFFFDC, 0);
    SW = 18'h00009; row("0009", 32'h00000009, 0);    SW[17] = 1; row("0009 << 2", 32'h00000024, 0);
`elsif EX7
    for (i = 0; i < 32; i = i + 1) dut.rf.rf[i] = 0;     // the FPGA registers are 0 after configuration
    press(1);
    SW = 18'h02007; press(0); row("write R1 = 07", 32'h00070000, 0);
    SW = 18'h04008; press(0); row("write R2 = 08", 32'h00080000, 0);
    SW = 18'h06009; press(0); row("write R3 = 09", 32'h00090000, 0);
    SW = 18'h0800A; press(0); row("write R4 = 0A", 32'h000A0000, 0);
    SW = 18'h0A00B; press(0); row("write R5 = 0B", 32'h000B0000, 0);
    SW = 18'h02500;           row("read R1, R5", 32'h0007000B, 0);
    SW = 18'h06400;           row("read R3, R4", 32'h0009000A, 0);
    SW = 18'h0A500;           row("read R5, R5", 32'h000B000B, 0);
    SW = 18'h003FF; press(0); row("write R0 = FF, stays 0", 32'h00000009, 0);
    SW = 18'h3E15A; press(0); row("write R31 = 5A", 32'h005A0007, 0);
`elsif EX8
    SW = {3'b010,1'b0,7'd8, 7'd2};   row("8 + 2",       32'h0000000A, 0);
    SW = {3'b110,1'b0,7'd8, 7'd2};   row("8 - 2",       32'h00000006, 0);
    SW = {3'b000,1'b0,7'd8, 7'd2};   row("8 and 2",     32'h00000000, 1);
    SW = {3'b001,1'b0,7'd8, 7'd2};   row("8 or 2",      32'h0000000A, 0);
    SW = {3'b111,1'b0,7'd8, 7'd2};   row("slt 8, 2",    32'h00000000, 1);
    SW = {3'b111,1'b0,7'd2, 7'd8};   row("slt 2, 8",    32'h00000001, 0);
    SW = {3'b110,1'b0,7'd8, 7'd8};   row("8 - 8",       32'h00000000, 1);
    SW = {3'b111,1'b0,-7'sd5,7'd3};  row("slt -5, 3",   32'h00000001, 0);
    SW = {3'b111,1'b0,7'd3,-7'sd5};  row("slt 3, -5",   32'h00000000, 1);
    SW = {3'b010,1'b0,7'd63,7'd63};  row("63 + 63",     32'h0000007E, 0);
    SW = {3'b110,1'b0,-7'sd64,7'd63};row("-64 - 63",    32'hFFFFFF81, 0);
    SW[14] = 1;                      row("SW14 = 1: a, b", 32'hFFC0003F, 0);
`elsif EX9
    SW = {1'b0,3'b0,6'd1, 8'h00};           row("word 1 before a write", 32'h00000000, 0);
    SW = {1'b1,3'b0,6'd1, 8'h37}; press(0); row("write 37 to word 1", 32'h00000037, 1);
    SW = {1'b1,3'b0,6'd2, 8'h20}; press(0); row("write 20 to word 2", 32'h00000020, 1);
    SW = {1'b0,3'b0,6'd1, 8'h99}; press(0); row("SW17 = 0: no write", 32'h00000037, 0);
    SW = {1'b1,3'b0,6'd63,8'hAB}; press(0); row("write AB to word 63", 32'h000000AB, 1);
    SW = {1'b0,3'b0,6'd2, 8'h00};           row("word 2 kept its value", 32'h00000020, 0);
`elsif EX10
    for (i = 0; i < 32; i = i + 1) dut.dp.rf.rf[i] = 0;  // the FPGA registers are 0 after configuration
    SW = 18'h02020; press(2); row("li $t0, 32",          32'h00200000, 1);
    SW = 18'h02437; press(2); row("li $t1, 55",          32'h00370000, 1);
    SW = 18'h04109;           row("and before KEY0",     32'h00000020, 0);
                    press(0); row("and $s0, $t0, $t1",   32'h00200020, 0);
    SW = 18'h0C109;           row("or before KEY0",      32'h00200037, 0);
                    press(0); row("or $s0, $t0, $t1",    32'h00370037, 0);
    SW = 18'h14509;           row("add before KEY0",     32'h00000057, 0);
                    press(0); row("add $s1, $t0, $t1",   32'h00570057, 0);
    SW = 18'h34909;           row("sub before KEY0",     32'h0000FFE9, 0);
                    press(0); row("sub $s2, $t0, $t1",   32'hFFE9FFE9, 0);
    SW = 18'h3D251;           row("slt before KEY0",     32'h00000001, 0);
                    press(0); row("slt $s4, $s2, $s1",   32'h00010001, 0);
    SW = 18'h3D232;           row("slt before KEY0",     32'h00010000, 1);
                    press(0); row("slt $s4, $s1, $s2",   32'h00000000, 1);
    SW = 18'h10109; press(0); row("add $zero, $t0, $t1", 32'h00000057, 0);
`endif
    $display("board table: %0d rows, %0d errors -> %s", rows, errors, errors ? "FAIL" : "PASS");
    $finish;
  end
endmodule
