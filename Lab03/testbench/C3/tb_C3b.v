// Testbench for exercise C3b (mux16_gl) - applies the input vectors, prints the truth table and dumps a VCD
// Compare every printed row and the waveform with the expected truth table in the homework.
`timescale 1ns/1ps
module tb_C3b;
  reg  [3:0] s;
  reg  [15:0] d;
  wire y;
  integer i, errors;
  mux16_gl dut (.s(s), .d(d), .y(y));

  task show; begin
    $display("%6t  %b  %h  |  %b", $time, s, d, y);
  end endtask

  initial begin
    $dumpfile("tb_C3b.vcd"); $dumpvars(0, tb_C3b);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Le Nguyen Kha Ngan, ID: EEEEIU23017", "C3b");   // TODO: personalize
    $display("  time  s  d  |  y");
    s = 4'd0; d = 16'd1; #10; show;
    s = 4'd0; d = 16'd65534; #10; show;
    s = 4'd1; d = 16'd2; #10; show;
    s = 4'd1; d = 16'd65533; #10; show;
    s = 4'd2; d = 16'd4; #10; show;
    s = 4'd2; d = 16'd65531; #10; show;
    s = 4'd3; d = 16'd8; #10; show;
    s = 4'd3; d = 16'd65527; #10; show;
    s = 4'd4; d = 16'd16; #10; show;
    s = 4'd4; d = 16'd65519; #10; show;
    s = 4'd5; d = 16'd32; #10; show;
    s = 4'd5; d = 16'd65503; #10; show;
    s = 4'd6; d = 16'd64; #10; show;
    s = 4'd6; d = 16'd65471; #10; show;
    s = 4'd7; d = 16'd128; #10; show;
    s = 4'd7; d = 16'd65407; #10; show;
    s = 4'd8; d = 16'd256; #10; show;
    s = 4'd8; d = 16'd65279; #10; show;
    s = 4'd9; d = 16'd512; #10; show;
    s = 4'd9; d = 16'd65023; #10; show;
    s = 4'd10; d = 16'd1024; #10; show;
    s = 4'd10; d = 16'd64511; #10; show;
    s = 4'd11; d = 16'd2048; #10; show;
    s = 4'd11; d = 16'd63487; #10; show;
    s = 4'd12; d = 16'd4096; #10; show;
    s = 4'd12; d = 16'd61439; #10; show;
    s = 4'd13; d = 16'd8192; #10; show;
    s = 4'd13; d = 16'd57343; #10; show;
    s = 4'd14; d = 16'd16384; #10; show;
    s = 4'd14; d = 16'd49151; #10; show;
    s = 4'd15; d = 16'd32768; #10; show;
    s = 4'd15; d = 16'd32767; #10; show;
    $finish;
  end
endmodule
