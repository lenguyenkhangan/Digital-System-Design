// G2 task: my own 6-instruction program for the accumulator
`timescale 1ns/1ps
module tb_G2x;
  reg  [3:0] din; reg [1:0] op; reg en, clk, clrn;
  wire [3:0] acc; wire cout, v, zero;
  reg  [3:0] r;
  integer i, errors;
  acc4_gl dut (.din(din), .op(op), .en(en), .clk(clk), .clrn(clrn), .acc(acc), .cout(cout), .v(v), .zero(zero));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn)
    if (!clrn) r <= 0;
    else if (en) case (op)
      2'b00: r <= r & din;
      2'b01: r <= r | din;
      2'b10: r <= r + din;
      2'b11: r <= r - din;
    endcase
  task instr(input [1:0] o, input [3:0] d, input e, input [8*12-1:0] txt); begin
    op = o; din = d; en = e;
    @(negedge clk);
    $display("%6t  %0s  | acc = %b (%0d)", $time, txt, acc, acc);
  end endtask
  initial begin
    $dumpfile("tb_G2x.vcd"); $dumpvars(0, tb_G2x);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; op = 0; din = 0; en = 0;
    $display("Exercise G2 (my program) - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    instr(2'b01, 4'd9,  1, "OR  9     ");   // by hand: 0 | 9 = 9
    instr(2'b10, 4'd3,  1, "ADD 3     ");   // by hand: 9 + 3 = 12
    instr(2'b00, 4'd6,  1, "AND 6     ");   // by hand: 1100 & 0110 = 0100 = 4
    instr(2'b11, 4'd5,  1, "SUB 5     ");   // by hand: 4 - 5 = -1 = 1111 = 15
    instr(2'b10, 4'd2,  1, "ADD 2     ");   // by hand: 15 + 2 = 17 = 1 (carry)
    instr(2'b01, 4'd8,  1, "OR  8     ");   // by hand: 0001 | 1000 = 9
    $finish;
  end
endmodule
