// Testbench for exercise E8 (ring_johnson_top) - reset, then let it run; check the state sequence row by row
`timescale 1ns/1ps
module tb_E8;
  reg  clk, rstn;
  wire [3:0] q_ring, q_john;
  reg  [3:0] rr, rj;
  integer i, errors;
  ring_johnson_top dut (.clk(clk), .rstn(rstn), .q_ring(q_ring), .q_john(q_john));
  always #10 clk = ~clk;
  always @(posedge clk or negedge rstn) if (!rstn) begin rr <= 4'b1000; rj <= 0; end
    else begin rr <= {rr[0], rr[3:1]}; rj <= {~rj[0], rj[3:1]}; end
  initial begin
    $dumpfile("tb_E8.vcd"); $dumpvars(0, tb_E8);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; rstn = 0;
    $display("Exercise E8 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  clock  ring y1..y4  Johnson y1..y4");
    #15 rstn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    for (i = 1; i <= 10; i = i + 1) begin
      @(negedge clk);
      $display("%5d    %b         %b", i, q_ring, q_john);
    end
    $finish;
  end
endmodule
