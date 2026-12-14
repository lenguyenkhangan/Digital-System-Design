// Testbench for exercise E3 (universal shift register): load, shift right, shift left, hold
`timescale 1ns/1ps
module tb_E3;
  reg  [3:0] din; reg [1:0] mode; reg sr_in, sl_in, clk, clrn;
  wire [3:0] q;
  reg  [3:0] r;
  integer i, errors;
  ushift4_gl dut (.din(din), .mode(mode), .sr_in(sr_in), .sl_in(sl_in), .clk(clk), .clrn(clrn), .q(q));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn)
    if (!clrn) r <= 0;
    else case (mode)
      2'b00: r <= r;
      2'b01: r <= {sr_in, r[3:1]};
      2'b10: r <= {r[2:0], sl_in};
      2'b11: r <= din;
    endcase
  initial begin
    $dumpfile("tb_E3.vcd"); $dumpvars(0, tb_E3);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; mode = 0; din = 0; sr_in = 0; sl_in = 0;
    $display("Exercise E3 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  time  mode din  sr_in sl_in | q");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 0; i < 14; i = i + 1) begin
      case (i)
        0: begin mode = 2'b11; din = 4'b1011; end           // load
        1, 2: begin mode = 2'b01; sr_in = 0; end            // shift right twice
        3: begin mode = 2'b01; sr_in = 1; end
        4: begin mode = 2'b00; end                          // hold
        5, 6: begin mode = 2'b10; sl_in = 1; end            // shift left
        7: begin mode = 2'b10; sl_in = 0; end
        8: begin mode = 2'b00; end
        9: begin mode = 2'b11; din = 4'b0110; end
        10: begin mode = 2'b10; sl_in = 0; end
        11: begin mode = 2'b01; sr_in = 1; end
        default: begin mode = 2'b01; sr_in = 0; end
      endcase
      @(negedge clk);
      $display("%6t   %b  %b   %b     %b   | %b", $time, mode, din, sr_in, sl_in, q);
    end
    $finish;
  end
endmodule
