`timescale 1ns/1ps
// tb_lab8_ex3: self-checking test of the DE2 top level of Lab Exercise 3
//   part 1: the rows of Table 3.1 (board test), printed as on the board
//   part 2: all 8 x 8 values of a, b for the 5 operations (320 cases), result[15:0] read back
//           from HEX3..HEX0 and zero from LEDR9, compared with a behavioural reference
module tb_lab8_ex3;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'hF;
  reg  [17:0] SW  = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer errors = 0, n = 0, ia, ib, k;
  reg [2:0] f;
  reg [31:0] e;                                 // expected 32-bit result

  lab8_ex3 DUT (.CLOCK_50(CLOCK_50), .KEY(KEY), .SW(SW), .LEDR(LEDR), .LEDG(LEDG),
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
  wire [15:0] res = {hex(HEX3), hex(HEX2), hex(HEX1), hex(HEX0)};
  wire [7:0]  da  = {hex(HEX7), hex(HEX6)};
  wire [7:0]  db  = {hex(HEX5), hex(HEX4)};
  wire        zero = LEDR[9];

  function [31:0] ref(input [31:0] a, b, input [2:0] f);   // same model as tb_alu
    case (f)
      3'b000: ref = a + b;
      3'b001: ref = a - b;
      3'b010: ref = a & b;
      3'b011: ref = a | b;
      3'b101: ref = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
      default: ref = 32'bx;
    endcase
  endfunction

  // one row of Table 3.1: set SW8..0, print what the board shows, compare
  task row(input [2:0] fc, input [2:0] a3, input [2:0] b3, input [15:0] exp, input ez);
    begin
      SW = {9'b0, fc, b3, a3}; #10;
      $display("%s SW8..6=%b a=%2d b=%2d | HEX7..0 = %h %h %h  zero=%b",
               (res === exp && zero === ez) ? "ok  " : "FAIL",
               fc, $signed(a3), $signed(b3), da, db, res, zero);
      if (res !== exp || zero !== ez) errors = errors + 1;
    end
  endtask

  initial begin
    $dumpfile("logs/tb_lab8_ex3.vcd");
    $dumpvars(0, tb_lab8_ex3);
    $display("--- Table 3.1 (board test) ---");
    row(3'b000, 3'b011, 3'b010, 16'h0005, 1'b0);   //  3 +  2
    row(3'b001, 3'b011, 3'b011, 16'h0000, 1'b1);   //  3 -  3
    row(3'b001, 3'b001, 3'b011, 16'hFFFE, 1'b0);   //  1 -  3
    row(3'b101, 3'b100, 3'b001, 16'h0001, 1'b0);   // -4 <  1
    row(3'b101, 3'b001, 3'b100, 16'h0000, 1'b1);   //  1 < -4
    row(3'b010, 3'b011, 3'b110, 16'h0002, 1'b0);   //  3 & -2
    row(3'b011, 3'b101, 3'b010, 16'hFFFF, 1'b0);   // -3 |  2
    $display("--- all a, b in -4..3 for add, sub, and, or, slt ---");
    for (k = 0; k < 5; k = k + 1) begin
      case (k) 0: f = 3'b000; 1: f = 3'b001; 2: f = 3'b010; 3: f = 3'b011; default: f = 3'b101; endcase
      for (ia = 0; ia < 8; ia = ia + 1)
        for (ib = 0; ib < 8; ib = ib + 1) begin
          SW = {9'b0, f, ib[2:0], ia[2:0]}; #10; n = n + 1;
          e = ref({{29{ia[2]}}, ia[2:0]}, {{29{ib[2]}}, ib[2:0]}, f);
          if (res !== e[15:0] || zero !== (e == 0) ||
              da !== {{5{ia[2]}}, ia[2:0]} || db !== {{5{ib[2]}}, ib[2:0]} || LEDG[2:0] !== f) begin
            errors = errors + 1;
            $display("FAIL f=%b a=%0d b=%0d result=%h zero=%b", f, $signed(ia[2:0]), $signed(ib[2:0]), res, zero);
          end
        end
    end
    $display("     %0d cases checked", n);
    $display("Errors = %0d", errors);
    if (errors == 0) $display("PASS tb_lab8_ex3");
    $finish;
  end
endmodule
