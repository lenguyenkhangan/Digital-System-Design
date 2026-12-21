`timescale 1ns/1ps
// tb_lab8_ex5: checks the DE2 top level of Lab Exercise 5 against the expected display of the manual
//   (tb_demos.v, Lab 5 part) and the SW4 (funct7b5) extra
module tb_lab8_ex5;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer     i, errors = 0;
  reg  [8:0]  expled [0:13];
  reg  [2:0]  expctl [0:13];

  lab8_ex5 DUT (.CLOCK_50(1'b0), .KEY(4'hF), .SW(SW), .LEDR(LEDR), .LEDG(LEDG),
                .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3),
                .HEX4(HEX4), .HEX5(HEX5), .HEX6(HEX6), .HEX7(HEX7));

  // segment pattern -> hex digit (active low, as hex7seg)
  function [4:0] dig(input [6:0] s);
    case (s)
      7'b1000000: dig = 0;  7'b1111001: dig = 1;  7'b0100100: dig = 2;  7'b0110000: dig = 3;
      7'b0011001: dig = 4;  7'b0010010: dig = 5;  7'b0000010: dig = 6;  7'b1111000: dig = 7;
      7'b0000000: dig = 8;  7'b0010000: dig = 9;  7'b0001000: dig = 10; 7'b0000011: dig = 11;
      7'b1000110: dig = 12; 7'b0100001: dig = 13; 7'b0000110: dig = 14; 7'b0001110: dig = 15;
      default:    dig = 5'h1F;
    endcase
  endfunction

  task check(input [8:0] led, input [2:0] ctl, input [8*8-1:0] what);
    begin
      #1;
      if (LEDR[9:1] === led && LEDR[0] === 0 && LEDR[17:10] === 0 &&
          dig(HEX0) === {2'b0, ctl} && LEDG[2:0] === ctl && dig(HEX6) === {1'b0, SW[3:0]})
        $display("ok   SW4=%b instr %2d %s: LED9..1 = %b  ALUControl = %b  HEX5..2 = op %0h%0h f3 %0h f7 %0h  ALUOp %b",
                 SW[4], SW[3:0], what, LEDR[9:1], LEDG[2:0], dig(HEX5), dig(HEX4), dig(HEX3), dig(HEX2), LEDG[4:3]);
      else begin
        $display("FAIL SW4=%b instr %2d %s: LED9..1 = %b (exp %b)  ALUControl = %b (exp %b)",
                 SW[4], SW[3:0], what, LEDR[9:1], led, LEDG[2:0], ctl);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("logs/tb_lab8_ex5.vcd"); $dumpvars(0, tb_lab8_ex5);
    // expected display from the manual (tb/tb_demos.v)
    expled[0]  = 9'b100100100; expctl[0]  = 3'b000;  expled[1]  = 9'b001110000; expctl[1]  = 3'b000;
    expled[2]  = 9'b100000000; expctl[2]  = 3'b000;  expled[3]  = 9'b100000000; expctl[3]  = 3'b001;
    expled[4]  = 9'b100000000; expctl[4]  = 3'b010;  expled[5]  = 9'b100000000; expctl[5]  = 3'b011;
    expled[6]  = 9'b100000000; expctl[6]  = 3'b101;  expled[7]  = 9'b010000010; expctl[7]  = 3'b001;
    expled[8]  = 9'b100100000; expctl[8]  = 3'b000;  expled[9]  = 9'b100100000; expctl[9]  = 3'b010;
    expled[10] = 9'b100100000; expctl[10] = 3'b011;  expled[11] = 9'b100100000; expctl[11] = 3'b101;
    expled[12] = 9'b111001001; expctl[12] = 3'b000;  expled[13] = 9'b000000000; expctl[13] = 3'b000;
    $display("--- SW3..0 = instruction; LED9..1 = RegW ImmSrc ALUSrc MemW ResSrc Br J; HEX0 = ALUControl ---");
    for (i = 0; i < 14; i = i + 1) begin
      SW = i; #9;
      check(expled[i], expctl[i], "        ");
    end
    $display("--- SW4 = 1 inverts funct7b5 ---");
    SW = 18'h12; #9; check(9'b100000000, 3'b001, "add->sub");  // R-type, f7b5=1 -> sub
    SW = 18'h13; #9; check(9'b100000000, 3'b000, "sub->add");  // R-type, f7b5=0 -> add
    SW = 18'h18; #9; check(9'b100100000, 3'b000, "addi*   ");   // I-type, f7b5=1 -> still add (op[5]=0)
    if (errors == 0) $display("PASS tb_lab8_ex5"); else $display("FAIL tb_lab8_ex5: %0d errors", errors);
    $finish;
  end
endmodule
