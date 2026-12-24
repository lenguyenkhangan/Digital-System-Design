// tb_key.v : what one key press does (answer to question 1 of Experiment 1, and the bouncing key).
// Compares en = ~KEY0, the simple key_pulse (Experiments 1-9) and the key_pulse with filter (Experiment 10, here x_key_pulse).
//   iverilog -g2005 -s tb_key -o t.vvp tb_key.v ../src/ex3/lab4_ex3.v && vvp -n t.vvp
`timescale 1ns/1ps
module tb_key;
  reg clk=0, rst=1, key=1; wire p, p2, h, h2; integer n=0, n2=0, direct=0, i;
  wire [31:0] pcd, pcp, x, y;
  always #10 clk=~clk;
  key_pulse   k1(.clk(clk),.rst_n(~rst),.key_n(key),.pulse(p),.pressed(h));
  x_key_pulse k2(.clk(clk),.rst_n(~rst),.key_n(key),.pulse(p2),.pressed(h2));
  pc_inc a(.clk(clk),.reset(rst),.en(~key),.pc(pcd),.pcplus4(x));
  pc_inc b(.clk(clk),.reset(rst),.en(p),.pc(pcp),.pcplus4(y));
  always @(posedge clk) begin if(p) n=n+1; if(p2) n2=n2+1; end
  initial begin
    #55 rst=0;
    // clean press of 1000 clocks
    @(negedge clk) key=0; repeat(1000) @(negedge clk); key=1; repeat(10) @(negedge clk);
    $display("clean press, 1000 clocks: en=~KEY0 gives pc=%0d (steps %0d); key_pulse gives pc=%0d (steps %0d)", pcd, pcd/4, pcp, pcp/4);
    repeat(1100000) @(negedge clk);
    n=0; n2=0;
    // bouncing press: 5 short contacts of 0.1 ms, then held 30 ms
    for(i=0;i<5;i=i+1) begin key=0; repeat(5000) @(negedge clk); key=1; repeat(5000) @(negedge clk); end
    key=0; repeat(1500000) @(negedge clk); key=1; repeat(1100000) @(negedge clk);
    $display("bouncing press: key_pulse (E1-E9) gives %0d pulses, key_pulse with filter (E10) gives %0d pulse", n, n2);
    $finish;
  end
endmodule

module x_key_pulse (
  input      clk, rst_n, key_n,
  output reg pulse,
  output     pressed
);
  reg [1:0]  sync   = 2'b11;
  reg [19:0] cnt    = 20'd0;
  reg        stable = 1'b1;
  reg        prev   = 1'b1;

  assign pressed = ~stable;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      sync   <= 2'b11;
      cnt    <= 20'd0;
      stable <= 1'b1;
      prev   <= 1'b1;
      pulse  <= 1'b0;
    end else begin
      sync <= {sync[0], key_n};
      if (sync[1] == stable) begin
        cnt <= 20'd0;
      end else begin
        cnt <= cnt + 20'd1;
        if (&cnt) stable <= sync[1];   // ~20 ms filter at 50 MHz
      end
      prev  <= stable;
      pulse <= prev & ~stable;          // 1 pulse when key is pressed
    end
  end
endmodule
