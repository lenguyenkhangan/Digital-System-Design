`timescale 1ns/1ps
// tb_lab8_ex2: self-checking test of the DE2 top level of Lab Exercise 2
//   sets SW5..2 (instruction) and SW1..0 (ImmSrc) as on the board and reads ImmExt back from
//   the eight digits: the rows of Table H2.1, the wrong-format case of the manual and the
//   extreme immediates (instructions 10..15); finally SW17 = 1 must show the instruction word
module tb_lab8_ex2;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'hF;
  reg  [17:0] SW  = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer errors = 0;

  lab8_ex2 DUT (.CLOCK_50(CLOCK_50), .KEY(KEY), .SW(SW), .LEDR(LEDR), .LEDG(LEDG),
                .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3),
                .HEX4(HEX4), .HEX5(HEX5), .HEX6(HEX6), .HEX7(HEX7));

  function [3:0] hex(input [6:0] s);            // active-low segments -> digit
    case (s)
      7'b1000000: hex = 4'h0;  7'b1111001: hex = 4'h1;  7'b0100100: hex = 4'h2;  7'b0110000: hex = 4'h3;
      7'b0011001: hex = 4'h4;  7'b0010010: hex = 4'h5;  7'b0000010: hex = 4'h6;  7'b1111000: hex = 4'h7;
      7'b0000000: hex = 4'h8;  7'b0010000: hex = 4'h9;  7'b0001000: hex = 4'hA;  7'b0000011: hex = 4'hB;
      7'b1000110: hex = 4'hC;  7'b0100001: hex = 4'hD;  7'b0000110: hex = 4'hE;  default:    hex = 4'hF;
    endcase
  endfunction
  wire [31:0] digits = {hex(HEX7), hex(HEX6), hex(HEX5), hex(HEX4), hex(HEX3), hex(HEX2), hex(HEX1), hex(HEX0)};

  task t(input [3:0] n, input [1:0] immsrc, input [31:0] exp, input [8*26-1:0] name);
    begin
      SW = {14'b0, n, immsrc}; #10;
      if (digits === exp && LEDR[9] === exp[31])
        $display("ok   SW5..2=%2d SW1..0=%b  %s ImmExt=%h (%0d) LEDR9=%b",
                 n, immsrc, name, digits, $signed(digits), LEDR[9]);
      else begin
        $display("FAIL SW5..2=%2d SW1..0=%b  %s ImmExt=%h expected %h", n, immsrc, name, digits, exp);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("logs/tb_lab8_ex2.vcd");
    $dumpvars(0, tb_lab8_ex2);
    $display("--- Table H2.1 ---");
    t( 0, 2'b00, 32'h00000005, "addi x2,x0,5       (I)");
    t( 1, 2'b00, 32'hFFFFFFF7, "addi x7,x3,-9      (I)");
    t( 2, 2'b00, 32'h00000060, "lw x2,96(x0)       (I)");
    t( 3, 2'b01, 32'h00000054, "sw x7,84(x3)       (S)");
    t( 4, 2'b01, 32'h00000020, "sw x2,0x20(x3)     (S)");
    t( 5, 2'b10, 32'h00000030, "beq x5,x7,+48      (B)");
    t( 6, 2'b10, 32'h00000008, "beq x4,x0,+8       (B)");
    t( 7, 2'b10, 32'hFFFFFFFC, "beq x2,x2,-4       (B)");
    t( 8, 2'b11, 32'h00000008, "jal x3,+8          (J)");
    t( 9, 2'b11, 32'hFFFFFFF8, "jal x1,-8          (J)");
    $display("--- wrong ImmSrc (decoder error) ---");
    t( 7, 2'b00, 32'hFFFFFFE2, "beq x2,x2,-4 as I-type ");
    $display("--- extreme immediates ---");
    t(10, 2'b00, 32'h0000000C, "addi x3,x0,12      (I)");
    t(11, 2'b00, 32'h00000001, "addi x2,x0,1       (I)");
    t(12, 2'b00, 32'hFFFFF800, "addi imm = -2048   (I)");
    t(13, 2'b00, 32'h000007FF, "addi imm = +2047   (I)");
    t(14, 2'b10, 32'hFFFFF000, "beq  imm = -4096   (B)");
    t(15, 2'b11, 32'hFFF00000, "jal  imm = -2^20   (J)");
    SW = {1'b1, 11'b0, 4'd3, 2'b01}; #10;        // SW17 = 1: show the instruction
    if (digits !== 32'h0471AA23) begin $display("FAIL SW17=1 shows %h", digits); errors = errors + 1; end
    else $display("ok   SW17=1: digits show the instruction %h", digits);
    $display("Errors = %0d", errors);
    if (errors == 0) $display("PASS tb_lab8_ex2");
    $finish;
  end
endmodule
