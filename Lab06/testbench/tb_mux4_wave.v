`timescale 1ns/1ps
// tb_mux4_wave: short waveform for Evidence 1.2 (tb_mux4 has 262144 tests, too long to view)
//   d3 d2 d1 d0 = 3 2 1 0, s goes 00 01 10 11, then the data are reversed (3 2 1 0 -> 0 1 2 3)
module tb_mux4_wave;
  reg  [3:0] d0, d1, d2, d3;
  reg  [1:0] s;
  wire [3:0] y;
  integer errors = 0;
  mux4 #(4) dut (d0, d1, d2, d3, s, y);
  task check(input [3:0] e);
    begin
      #10;
      if (y !== e) begin $display("ERROR s=%b y=%h exp %h", s, y, e); errors = errors + 1; end
      else $display("%3t  s=%b  d0=%h d1=%h d2=%h d3=%h  ->  y=%h ok", $time, s, d0, d1, d2, d3, y);
    end
  endtask
  initial begin
    $dumpfile("mux4_wave.vcd"); $dumpvars(0, tb_mux4_wave);
    d0 = 4'h0; d1 = 4'h1; d2 = 4'h2; d3 = 4'h3;
    s = 2'b00; check(4'h0);
    s = 2'b01; check(4'h1);
    s = 2'b10; check(4'h2);
    s = 2'b11; check(4'h3);
    d0 = 4'h3; d1 = 4'h2; d2 = 4'h1; d3 = 4'h0;
    s = 2'b10; check(4'h1);
    s = 2'b00; check(4'h3);
    $display("mux4 waveform: %0d errors -> %s", errors, errors ? "FAIL" : "PASS");
    $finish;
  end
endmodule
