// tb_board: self-checking test of the REAL board files src/exN/exN.v (N = 0 .. 12)
//   It presses KEY0/KEY1, moves the switches and reads the digits and the LEDs,
//   so it checks the same rows as the test tables and the photos of the report.
//   run from Lab06/ :  iverilog -g2005 -DTOP=ex8 -DEX=8 -s tb_board -o t.vvp testbench/tb_board.v src/ex8/ex8.v
//                      vvp -n t.vvp             (ex11 and ex12: add -DCPU_BOARD)
`timescale 1ns/1ps
module tb_board;
  reg         clk = 0;
  reg  [3:0]  key = 4'b1111;                  // the keys are active low
  reg  [17:0] sw  = 0;
  wire [17:0] ledr;
  wire [8:0]  ledg;
  wire [6:0]  s0, s1, s2, s3, s4, s5, s6, s7;
  integer     errors = 0, checks = 0, i, n6 = 0;
  `TOP dut (clk, key, sw, ledr, ledg, s0, s1, s2, s3, s4, s5, s6, s7);

  // short debounce time and fast "run" clock: simulation only
`ifdef CPU_BOARD                              // ex11 and ex12: the debouncers are inside cpu_board
  defparam dut.board.DB = 2;  defparam dut.board.DIV = 5;
`else
  defparam dut.d1.N = 2;      defparam dut.d2.N = 2;
`endif
  always #10 clk = ~clk;                      // 50 MHz

  // seven segments -> hex digit (the reverse of hex7seg)
  function [3:0] dig(input [6:0] s);
    case (s)
      7'b1000000: dig = 0;  7'b1111001: dig = 1;  7'b0100100: dig = 2;  7'b0110000: dig = 3;
      7'b0011001: dig = 4;  7'b0010010: dig = 5;  7'b0000010: dig = 6;  7'b1111000: dig = 7;
      7'b0000000: dig = 8;  7'b0010000: dig = 9;  7'b0001000: dig = 10; 7'b0000011: dig = 11;
      7'b1000110: dig = 12; 7'b0100001: dig = 13; 7'b0000110: dig = 14; 7'b0001110: dig = 15;
      default:    dig = 4'bx;
    endcase
  endfunction
  wire [15:0] lo   = {dig(s3), dig(s2), dig(s1), dig(s0)};
  wire [31:0] full = {dig(s7), dig(s6), dig(s5), dig(s4), lo};

  task reset; begin key[0] = 0; #400 key[0] = 1; #400; end endtask
  task press; begin key[1] = 0; #400 key[1] = 1; #400; end endtask
  task digits(input [31:0] e, input [8*34-1:0] what);     // digits against the expected value
    begin
      #5 checks = checks + 1;
      if ((`EX < 6 || `EX == 9) ? (lo !== e[15:0] || {s7,s6,s5,s4} !== {28{1'b1}}) : (full !== e)) begin
        $display("ERROR %0s: digits %h, expected %h", what, full, e); errors = errors + 1;
      end else if (`EX < 6 || `EX == 9) $display("ok  %-34s sw=%b digits=%h", what, sw[9:0], lo);
      else                              $display("ok  %-34s sw=%b digits=%h", what, sw[9:0], full);
    end
  endtask
  task leds(input [9:0] e, input [9:0] mask, input [8*34-1:0] what);
    begin
      #5 checks = checks + 1;
      if ((ledr[9:0] & mask) !== (e & mask) || ledg !== 0) begin
        $display("ERROR %0s: LEDR %b, expected %b", what, ledr[9:0], e); errors = errors + 1;
      end else $display("ok  %-34s LEDR=%b", what, ledr[9:0]);
    end
  endtask
  task cpu(input [2:0] sel, input [4:0] a, input [31:0] e, input [8*34-1:0] what);
    begin sw[7:5] = sel; sw[4:0] = a; digits(e, what); end
  endtask

  // ex11: list every value that R[2] has while the CPU runs
  reg [31:0] last = 32'hx;
  reg        watch = 0;
  always @(full) if (watch) begin
    #1 if (full !== last) begin $display("    R[2] on the digits: %h", full); last = full; end
    if (full === 32'd6) n6 = n6 + 1;
  end

  initial begin
    reset;
    case (`EX)
    0: begin
      sw = 10'h000; digits(16'h0000, "all switches down");  leds(10'h000, 10'h3FF, "LEDs");
      sw = 10'h2A5; digits(16'h02A5, "10 1010 0101");       leds(10'h2A5, 10'h3FF, "LEDs");
      sw = 10'h3FF; digits(16'h03FF, "all switches up");    leds(10'h3FF, 10'h3FF, "LEDs");
    end
    1: begin
      sw = 10'b00_11100100; digits(0, "s=00 -> d0");
      sw = 10'b01_11100100; digits(1, "s=01 -> d1");
      sw = 10'b10_11100100; digits(2, "s=10 -> d2");  leds(2, 10'h3FF, "LEDs = y");
      sw = 10'b11_11100100; digits(3, "s=11 -> d3");
      sw = 10'b10_00011011; digits(1, "s=10, other data");
    end
    2: begin
      digits(0, "after reset");
      sw = 10'b01_01010110; press; digits(16'h56, "en=1: load 56");  leds(10'b1001010110, 10'h3FF, "LEDs");
      sw = 10'b00_11111111; press; digits(16'h56, "en=0: hold 56");  leds(10'b0001010110, 10'h3FF, "LEDs");
      sw = 10'b01_11111111; press; digits(16'hFF, "en=1: load FF");
      reset; digits(0, "reset again");
    end
    3: begin
      sw = 10'b00_0011_0101; digits(16'h0008, "5 + 3");       leds(0, 10'h200, "Zero = 0");
      sw = 10'b01_0101_0011; digits(16'hFFFE, "3 - 5");       leds(0, 10'h200, "Zero = 0");
      sw = 10'b01_0101_0101; digits(16'h0000, "5 - 5");       leds(10'h200, 10'h200, "Zero = 1");
      sw = 10'b11_0001_1110; digits(16'h0001, "slt(-2, 1)");
      sw = 10'b10_1100_0011; digits(16'hFFFF, "3 | -4");
    end
    4: begin
      sw = {5'd21, 5'd3}; press; digits(16'h0015, "R[3] <- 21");
      sw = {5'd7,  5'd4}; press; digits(16'h0007, "R[4] <- 7");
      sw = {5'd0,  5'd3};        digits(16'h0015, "read R[3], no press");
      sw = {5'd9,  5'd0}; press; digits(16'h0000, "R[0] <- 9 is ignored");
    end
    5: begin
      sw = 10'h000; digits(16'h0005, "word 0, low half");
      sw = 10'h200; digits(16'h2002, "word 0, high half");
      sw = 10'h002; digits(16'hFFF7, "word 2, low half");
      sw = 10'h206; digits(16'h10A7, "word 6, high half");
      sw = 10'h011; digits(16'h0054, "word 17, low half");
    end
    6: begin                                              // SW0 = PCEn, SW1 = IRWrite, SW9: PC / IR
      sw = 10'h200; digits(0, "PC after reset");
      sw = 10'h003; press; digits(32'h20020005, "fetch 1: IR");  sw = 10'h203; digits(4, "fetch 1: PC");
      sw = 10'h000; press; digits(32'h20020005, "hold: IR");     sw = 10'h200; digits(4, "hold: PC");
      sw = 10'h003; press; digits(32'h2003000C, "fetch 2: IR");  sw = 10'h203; digits(8, "fetch 2: PC");
      leds(10'b0000001011, 10'h3FF, "LEDR[7:2] = PC[7:2] = 2");
    end
    7: begin                                              // SW9:8 = PC / IR / ALUOut / R[SW4:0]
      sw = 0; digits(0, "PC after reset"); leds(0, 10'h00F, "state S0");
      for (i = 0; i < 32; i = i + 1) press;               // 8 instructions, 32 clocks
      leds(0, 10'h00F, "state S0 after 32 presses");
      sw = {2'b00, 8'd0}; digits(32'h20, "PC");
      sw = {2'b11, 8'd2}; digits(5, "R[2]");      sw = {2'b11, 8'd3}; digits(12, "R[3]");
      sw = {2'b11, 8'd4}; digits(7, "R[4]");      sw = {2'b11, 8'd5}; digits(11, "R[5]");
      sw = {2'b11, 8'd7}; digits(32'hFFFFFFFE, "R[7]");
    end
    8, 10: begin                                          // the CPU, one clock for each press
      sw = 0; digits(0, "PC after reset");
      press; digits(4, "press 1: PC"); leds(1, 10'h30F, "press 1: S1");
      press; leds(9, 10'h30F, "press 2: S9");
      press; leds(10, 10'h30F, "press 3: S10");
      press; leds(0, 10'h30F, "press 4: S0");  cpu(3, 2, 5, "R[2] after 4 presses");
      for (i = 4; i < 62; i = i + 1) press;
      leds(10'h200, 10'h30F, "62 presses: done = 1, S0");
      cpu(5, 0, 62, "cycle counter");  cpu(3, 2, 7, "R[2]");  cpu(3, 5, 11, "R[5]");
      cpu(3, 7, 7, "R[7]");  cpu(4, 20, 7, "Mem[80]");  cpu(4, 21, 7, "Mem[84]");
      cpu(0, 0, 32'h48, "PC");  press; cpu(1, 0, 32'h08000012, "IR = j halt");
      press; press; cpu(0, 0, 32'h48, "PC stays in the halt loop");
    end
    9: begin                                              // digits = {state, IorD M2R RDst, SrcB PCSrc ALUOp}
      sw = 6'b100011; reset;
      digits(16'h0010, "lw reset: S0");  leds(10'b101000_0000, 10'h3FF, "LEDs S0");
      press; digits(16'h1030, "lw press 1: S1");  leds(10'b000000_0001, 10'h3FF, "LEDs S1");
      press; digits(16'h2020, "lw press 2: S2");  leds(10'b000010_0010, 10'h3FF, "LEDs S2");
      press; digits(16'h3100, "lw press 3: S3");  leds(10'b000000_0011, 10'h3FF, "LEDs S3");
      press; digits(16'h4080, "lw press 4: S4");  leds(10'b000100_0100, 10'h3FF, "LEDs S4");
      press; digits(16'h0010, "lw press 5: S0");
      sw = 6'b000100; press; press; digits(16'h8005, "beq: S8");  leds(10'b000011_1000, 10'h3FF, "LEDs S8");
      reset; sw = 6'b000010; press; press; digits(16'hB008, "j: S11"); leds(10'b100000_1011, 10'h3FF, "LEDs S11");
    end
    11: begin
      sw = 0; digits(0, "PC after reset"); leds(0, 10'h30F, "S0");
      for (i = 1; i <= 16; i = i + 1) begin               // Test 1 of the manual
        press;
        if (i == 1)  begin cpu(0, 0, 32'h04, "press 1: PC");  leds(1, 10'h30F, "S1");  end
        if (i == 4)  cpu(3, 2, 5, "press 4: R[2]");
        if (i == 8)  cpu(3, 3, 12, "press 8: R[3]");
        if (i == 9)  begin cpu(0, 0, 32'h0C, "press 9: PC");  leds(1, 10'h30F, "S1");  end
        if (i == 12) cpu(3, 7, 3, "press 12: R[7]");
        if (i == 13) begin cpu(0, 0, 32'h10, "press 13: PC"); leds(1, 10'h30F, "S1");  end
        if (i == 14) leds(6, 10'h30F, "press 14: S6");
        if (i == 16) cpu(3, 4, 7, "press 16: R[4]");
      end
      key[0] = 0; #400 sw = 10'b1_0_011_00010; #400;      // change to RUN while reset is pressed
      last = full; watch = 1; key[0] = 1;                 // Test 2: SW9 = 1, R[2] on the digits
      wait (ledr[9]); #3000; watch = 0;
      $display("    digits showed 00000006: %0d times", n6);
      leds(10'h200, 10'h200, "done LED");
      cpu(3, 2, 7, "R[2]"); cpu(3, 7, 7, "R[7]"); cpu(3, 5, 11, "R[5]");
      cpu(4, 20, 7, "Mem[80]"); cpu(4, 21, 7, "Mem[84]"); cpu(1, 0, 32'h08000012, "IR = j halt");
    end
    12: begin                                             // bne program of ex12.v, RUN mode
      key[0] = 0; #400 sw = 10'b1_0_000_00000; #400 key[0] = 1;
      wait (ledr[9]); #3000;
      leds(10'h200, 10'h200, "done LED");
      cpu(3, 3, 3, "R[3]"); cpu(3, 2, 0, "R[2] loop counter"); cpu(3, 4, 7, "R[4]");
      cpu(4, 21, 7, "Mem[84]"); cpu(1, 0, 32'h08000009, "IR = j halt");
    end
    endcase
    $display("tb_board %0d: %0d checks, %0d errors -> %s", `EX, checks, errors, errors ? "FAIL" : "PASS");
    $finish;
  end
  initial begin #2000000 $display("TIMEOUT"); $finish; end
endmodule
