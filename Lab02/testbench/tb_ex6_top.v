// Experiment 6, part A (Icarus Verilog).
// Icarus cannot read VHDL and ModelSim-Altera accepts only one language, so the
// mixed design is checked in two halves:
//   A) this file: the Verilog top level lab2_ex6 is compared with lab2_ex4 at every
//      clock. The VHDL counter is replaced by the Verilog stand-in below.
//      It also writes trace.txt (inputs and outputs of the four counters) and hex.txt.
//   B) tb_bcd_trace.vhd: the REAL VHDL counters replay trace.txt.
`timescale 1ns/1ps
module bcd_counter_vhd #(parameter MAX = 9)          // stand-in, same ports as the entity
  (input clk, rst_n, clr, en, output [3:0] q, output co);
  bcd_counter #(.MAX(MAX)) u (.clk(clk), .rst_n(rst_n), .clr(clr), .en(en), .q(q), .co(co));
endmodule

module tb_ex6_top;
  reg clk = 0; always #10 clk = ~clk;
  reg [3:0] KEY = 4'hF; reg [17:0] SW; integer err = 0, clocks = 0, i, f; reg on = 0;
  wire [82:0] o4, o6;                    // {LEDR, LEDG, HEX7..HEX0}
  lab2_ex4 #(.CLK_HZ(1000)) v4 (clk, KEY, SW, o4[82:65], o4[64:56], o4[6:0], o4[13:7], o4[20:14],
            o4[27:21], o4[34:28], o4[41:35], o4[48:42], o4[55:49]);
  lab2_ex6 #(.CLK_HZ(1000)) v6 (clk, KEY, SW, o6[82:65], o6[64:56], o6[6:0], o6[13:7], o6[20:14],
            o6[27:21], o6[34:28], o6[41:35], o6[48:42], o6[55:49]);
  reg [3:0] h; wire [6:0] s; hex7seg a (.hex(h), .seg(s));
  always @(negedge clk) if (on) begin
    clocks = clocks + 1; if (o4 !== o6) err = err + 1;
    $fdisplay(f, "%b %b %b %b%b%b%b %b", v4.rst_n, v4.clr, v4.tick & v4.run, v4.m1, v4.m0, v4.s1, v4.s0, v4.c3);
  end
  task run(input integer n); begin repeat (n) @(posedge clk); #1; end endtask
  task show(input [8*22-1:0] t);
    $display("%s : ex4 = %0d%0d:%0d%0d  ex6 = %0d%0d:%0d%0d", t, v4.m1, v4.m0, v4.s1, v4.s0, v6.m1, v6.m0, v6.s1, v6.s0); endtask
  initial begin
    f = $fopen("trace.txt", "w");
    #1 SW = 0; KEY[3] = 0; run(3); on = 1; run(2); KEY[3] = 1;
    SW[0] = 1; run(5001);   show("step 1: 5 s           ");
    run(55000);             show("step 2: 60 s          ");
    SW[0] = 0; run(10000);  show("step 3: stopped 10 s  ");
    SW[0] = 1; run(2000);   show("step 3: 2 s more      ");
    KEY[0] = 0; run(2); KEY[0] = 1; show("step 4: KEY0 = clear  ");
    SW[17] = 1; run(35900); show("step 5: fast mode     ");
    run(200);               show("step 5: 20 counts more");
    for (i = 0; i < 300; i = i + 1) begin          // random keys and switches
      SW[0] = $random; SW[17] = ($random & 3) != 0; KEY[0] = ($random & 7) != 0; KEY[3] = ($random & 15) != 0; run(7); end
    on = 0; $fclose(f);
    $display("lab2_ex6 = lab2_ex4 at %0d clocks, differences = %0d", clocks, err);
    f = $fopen("hex.txt", "w");
    for (i = 0; i < 16; i = i + 1) begin h = i; #5; $fdisplay(f, "%b", s); end
    $fclose(f); $display("RESULT part A: %0d errors -> %s", err, err ? "FAIL" : "PASS"); $finish;
  end
endmodule
