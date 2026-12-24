// tb_adder_ripple.v : the adder of Experiment 2 written as 32 full adders in a generate loop (question 3).
//   iverilog -g2005 -s tb_adder_ripple -o t.vvp tb_adder_ripple.v && vvp -n t.vvp
`timescale 1ns/1ps
module fulladder (input a, b, cin, output s, cout);
  assign s    = a ^ b ^ cin;
  assign cout = (a & b) | (cin & (a ^ b));
endmodule

module adder_ripple (input [31:0] a, b, output [31:0] y);
  wire [32:0] c;
  assign c[0] = 1'b0;
  genvar i;
  generate for (i = 0; i < 32; i = i + 1) begin : fa_loop
    fulladder fa (.a(a[i]), .b(b[i]), .cin(c[i]), .s(y[i]), .cout(c[i+1]));
  end endgenerate
endmodule

module tb_adder_ripple;
  reg  [31:0] a, b;
  wire [31:0] y;
  integer i, errors = 0;
  adder_ripple dut (.a(a), .b(b), .y(y));
  task check; begin
    #1 if (y !== a + b) begin errors = errors + 1; $display("ERROR %h + %h = %h", a, b, y); end
  end endtask
  initial begin
    a = 32'h00000000; b = 32'h00000004; check;
    a = 32'hFFFFFFFC; b = 32'h00000004; check;
    a = 32'h00000020; b = 32'hFFFFFFE0; check;
    a = 32'h7FFFFFFF; b = 32'h00000001; check;
    for (i = 0; i < 1000; i = i + 1) begin a = $random; b = $random; check; end
    $display("adder_ripple: 1004 tests, %0d errors -> %s", errors, errors ? "FAIL" : "PASS");
    $finish;
  end
endmodule
