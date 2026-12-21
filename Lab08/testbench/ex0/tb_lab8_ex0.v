`timescale 1ns/1ps
// tb_lab8_ex0: self-checking test of the DE2 top level of Lab Exercise 0
//   all 1024 values of SW9..0: LEDR9..0 must equal SW, HEX3..HEX0 must show SW in hexadecimal,
//   HEX7..HEX4 must be off
module tb_lab8_ex0;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'hF;
  reg  [17:0] SW  = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer i, errors = 0;

  lab8_ex0 DUT (.CLOCK_50(CLOCK_50), .KEY(KEY), .SW(SW), .LEDR(LEDR), .LEDG(LEDG),
                .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3),
                .HEX4(HEX4), .HEX5(HEX5), .HEX6(HEX6), .HEX7(HEX7));

  // expected active-low pattern of one hexadecimal digit
  function [6:0] seg(input [3:0] x);
    case (x)
      4'h0: seg = 7'b1000000;  4'h1: seg = 7'b1111001;  4'h2: seg = 7'b0100100;  4'h3: seg = 7'b0110000;
      4'h4: seg = 7'b0011001;  4'h5: seg = 7'b0010010;  4'h6: seg = 7'b0000010;  4'h7: seg = 7'b1111000;
      4'h8: seg = 7'b0000000;  4'h9: seg = 7'b0010000;  4'hA: seg = 7'b0001000;  4'hB: seg = 7'b0000011;
      4'hC: seg = 7'b1000110;  4'hD: seg = 7'b0100001;  4'hE: seg = 7'b0000110;  default: seg = 7'b0001110;
    endcase
  endfunction

  initial begin
    $dumpfile("logs/tb_lab8_ex0.vcd");
    $dumpvars(0, tb_lab8_ex0);
    for (i = 0; i < 1024; i = i + 1) begin
      SW = i; #10;
      if (LEDR !== {8'b0, SW[9:0]} ||
          HEX0 !== seg(SW[3:0]) || HEX1 !== seg(SW[7:4]) || HEX2 !== seg({2'b00, SW[9:8]}) ||
          HEX3 !== seg(4'h0) || {HEX7, HEX6, HEX5, HEX4} !== {28{1'b1}}) begin
        $display("FAIL SW=%h LEDR=%h HEX3..0=%b %b %b %b", SW[9:0], LEDR, HEX3, HEX2, HEX1, HEX0);
        errors = errors + 1;
      end
      if (i == 10 || i == 1023)   // the two cases of the manual / the photos
        $display("ok   SW9..0=%b -> LEDR9..0=%b, digits show %h", SW[9:0], LEDR[9:0], SW[9:0]);
    end
    $display("%0d values checked, Errors = %0d", i, errors);
    if (errors == 0) $display("PASS tb_lab8_ex0");
    $finish;
  end
endmodule
