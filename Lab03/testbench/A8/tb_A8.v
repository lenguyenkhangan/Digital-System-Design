// Testbench for exercise A8 (tri-state buffers) - watch for Z (high impedance) and X (bus contention)
`timescale 1ns/1ps
module tb_A8;
  reg  i0, i1, sel, a, en_a, b, en_b;
  wire y, bus;
  integer i, errors;
  tri_top dut (.i0(i0), .i1(i1), .sel(sel), .a(a), .en_a(en_a), .b(b), .en_b(en_b), .y(y), .bus(bus));
  initial begin
    $dumpfile("tb_A8.vcd"); $dumpvars(0, tb_A8);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise A8 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("Part (a) tri-state 2:1 mux");
    $display("  time  sel i1 i0 | y");
    a = 0; b = 0; en_a = 0; en_b = 0;
    for (i = 0; i < 8; i = i + 1) begin
      {sel, i1, i0} = i; #10;
      $display("%6t   %b   %b  %b  | %b", $time, sel, i1, i0, y);
    end
    $display("Part (b) shared bus");
    $display("  time  en_a a  en_b b | bus");
    for (i = 0; i < 16; i = i + 1) begin
      {en_a, a, en_b, b} = i; #10;
      $display("%6t    %b   %b    %b  %b |  %b", $time, en_a, a, en_b, b, bus);
    end
    $finish;
  end
endmodule
