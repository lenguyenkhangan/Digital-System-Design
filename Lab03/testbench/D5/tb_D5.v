// Testbench for exercise D5 (JK and T flip-flops built from dff_gl)
`timescale 1ns/1ps
module tb_D5;
  reg  j, k, t, clk, clrn;
  wire qjk, qnjk, qt, qnt;
  reg  rjk, rt;
  integer i, errors;
  jkff_gl ujk (.j(j), .k(k), .clk(clk), .clrn(clrn), .q(qjk), .qn(qnjk));
  tff_gl  ut  (.t(t), .clk(clk), .clrn(clrn), .q(qt), .qn(qnt));
  always #10 clk = ~clk;
  always @(posedge clk or negedge clrn)
    if (!clrn) begin rjk <= 0; rt <= 0; end
    else begin rjk <= j & ~rjk | ~k & rjk; rt <= t ^ rt; end
  initial begin
    $dumpfile("tb_D5.vcd"); $dumpvars(0, tb_D5);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0; clk = 0; clrn = 0; j = 0; k = 0; t = 0;
    $display("Exercise D5 - student: Le Nguyen Kha Ngan, ID: EEEEIU23017");   // TODO: personalize
    $display("  time  j k | q(JK)   t | q(T)     (q after the rising edge)");
    #15 clrn = 1; @(negedge clk);           // start on a falling edge, half a period before the first active edge
    // JK: 10 set, 00 hold, 01 reset, 11 toggle x3 ; T: 1 1 0 1 0 0 1 1
    for (i = 0; i < 8; i = i + 1) begin
      case (i)
        0: begin j = 1; k = 0; t = 1; end
        1: begin j = 0; k = 0; t = 1; end
        2: begin j = 0; k = 1; t = 0; end
        3: begin j = 1; k = 1; t = 1; end
        4: begin j = 1; k = 1; t = 0; end
        5: begin j = 1; k = 1; t = 0; end
        6: begin j = 0; k = 0; t = 1; end
        default: begin j = 1; k = 0; t = 1; end
      endcase
      @(negedge clk);
      $display("%6t  %b %b |  %b      %b |  %b", $time, j, k, qjk, t, qt);
    end
    $finish;
  end
endmodule
