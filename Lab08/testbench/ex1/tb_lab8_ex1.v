`timescale 1ns/1ps
// tb_lab8_ex1: self-checking test of the DE2 top level of Lab Exercise 1
//   presses KEY0 (reset) and KEY1 (STEP) as on the board, with the input sequence of Table H1.1,
//   and reads the four registers back from the digits and LEDs (debounce shortened: DB = 4)
module tb_lab8_ex1;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'hF;
  reg  [17:0] SW  = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer errors = 0;

  lab8_ex1 #(.DB(4)) DUT (.CLOCK_50(CLOCK_50), .KEY(KEY), .SW(SW), .LEDR(LEDR), .LEDG(LEDG),
                          .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3),
                          .HEX4(HEX4), .HEX5(HEX5), .HEX6(HEX6), .HEX7(HEX7));
  always #10 CLOCK_50 = ~CLOCK_50;              // 50 MHz

  // active-low seven-segment pattern -> hexadecimal digit
  function [3:0] hex(input [6:0] s);
    case (s)
      7'b1000000: hex = 4'h0;  7'b1111001: hex = 4'h1;  7'b0100100: hex = 4'h2;  7'b0110000: hex = 4'h3;
      7'b0011001: hex = 4'h4;  7'b0010010: hex = 4'h5;  7'b0000010: hex = 4'h6;  7'b1111000: hex = 4'h7;
      7'b0000000: hex = 4'h8;  7'b0010000: hex = 4'h9;  7'b0001000: hex = 4'hA;  7'b0000011: hex = 4'hB;
      7'b1000110: hex = 4'hC;  7'b0100001: hex = 4'hD;  7'b0000110: hex = 4'hE;  default:    hex = 4'hF;
    endcase
  endfunction
  wire [7:0] flopr    = {hex(HEX7), hex(HEX6)};
  wire [7:0] flopenr  = LEDG[7:0];
  wire [7:0] floprc   = {hex(HEX5), hex(HEX4)};
  wire [7:0] flopenrc = {hex(HEX1), hex(HEX0)};

  task press(input integer k);                   // hold the key, then release it
    begin
      KEY[k] = 1'b0; repeat (40) @(posedge CLOCK_50);
      KEY[k] = 1'b1; repeat (40) @(posedge CLOCK_50);
    end
  endtask

  // set the switches, press STEP, compare the four registers with the expected row
  task row(input [8*10-1:0] name, input e, input c, input [7:0] dv,
           input [7:0] er, een, erc, eenc);
    begin
      SW = {8'b0, c, e, dv};
      press(1);
      if (flopr === er && flopenr === een && floprc === erc && flopenrc === eenc &&
          LEDR[7:0] === erc && LEDR[9:8] === {e, c})
        $display("ok   %s: en=%b clr=%b d=%h | flopr=%h flopenr=%h floprc=%h flopenrc=%h",
                 name, e, c, dv, flopr, flopenr, floprc, flopenrc);
      else begin
        $display("FAIL %s: got %h %h %h %h expected %h %h %h %h",
                 name, flopr, flopenr, floprc, flopenrc, er, een, erc, eenc);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("logs/tb_lab8_ex1.vcd");
    $dumpvars(0, tb_lab8_ex1);
    press(0);                                    // KEY0: reset
    $display("--- Table H1.1 (one STEP press per row) ---");
    row("edge 1    ", 1, 0, 8'hAA, 8'hAA, 8'hAA, 8'hAA, 8'hAA);
    row("edge 2    ", 0, 0, 8'h55, 8'h55, 8'hAA, 8'h55, 8'hAA);   // stall
    row("edge 3    ", 1, 1, 8'h77, 8'h77, 8'h77, 8'h00, 8'h00);   // flush
    row("edge 4    ", 0, 1, 8'h99, 8'h99, 8'h77, 8'h00, 8'h00);   // clear > en
    row("edge 5    ", 1, 0, 8'h3C, 8'h3C, 8'h3C, 8'h3C, 8'h3C);
    $display("--- manual steps (lab1_demo) ---");
    press(0);
    row("d=03 en=1 ", 1, 0, 8'h03, 8'h03, 8'h03, 8'h03, 8'h03);
    row("stall     ", 0, 0, 8'h05, 8'h05, 8'h03, 8'h05, 8'h03);
    row("clr > en  ", 0, 1, 8'h07, 8'h07, 8'h03, 8'h00, 8'h00);
    $display("Errors = %0d", errors);
    if (errors == 0) $display("PASS tb_lab8_ex1");
    $finish;
  end
endmodule
