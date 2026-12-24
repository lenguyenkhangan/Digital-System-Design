// ============================================================================
// tb_step1_gray.v  -  Step 1: Gray code, gray2bin and the Gray pointer
//   T1 every 5-bit Gray code differs from the previous one in exactly one bit
//   T2 gray2bin(bin2gray(x)) = x for all 8-bit values
//   T3 gray_ptr counts like a reference model for 300 random clocks (with wrap-around)
// ============================================================================
`timescale 1ns/1ps
module tb_step1_gray;
    reg clk = 1'b0;  always #10 clk = ~clk;
    reg rst_n = 1'b0, inc = 1'b0;
    wire [4:0] bin, gray, bin_n, gray_n, back5;
    reg  [7:0] g8;  wire [7:0] b8;
    gray_ptr #(.AW(4)) dut (.clk(clk), .rst_n(rst_n), .inc(inc), .bin(bin), .gray(gray), .bin_next(bin_n), .gray_next(gray_n));
    gray2bin #(.N(5)) u_g5 (.g(gray), .b(back5));
    gray2bin #(.N(8)) u_g8 (.g(g8), .b(b8));
    integer errors = 0, i, ones, wraps = 0;  reg [4:0] model, prev_g;
    function [7:0] b2g(input [7:0] b); b2g = b ^ (b >> 1); endfunction
    initial begin
        $dumpfile("step1.vcd");  $dumpvars(0, tb_step1_gray);
        $display("--- T1 one bit changes per step (5-bit pointer, 32 codes)");
        #25 rst_n = 1'b1;
        @(negedge clk) inc = 1'b1;
        prev_g = 5'd0;
        for (i = 0; i < 32; i = i + 1) begin
            @(negedge clk);
            ones = (gray ^ prev_g); ones = ones[0] + ones[1] + ones[2] + ones[3] + ones[4];
            if (ones != 1) begin errors = errors + 1; $display("[%0t] FAIL bin %0d: gray %b -> %b changes %0d bits", $time, bin, prev_g, gray, ones); end
            if (gray !== b2g(bin)) begin errors = errors + 1; $display("[%0t] FAIL gray(%0d) = %b, expected %b", $time, bin, gray, b2g(bin)); end
            if (back5 !== bin) begin errors = errors + 1; $display("[%0t] FAIL gray2bin(%b) = %0d, expected %0d", $time, gray, back5, bin); end
            if (i < 8 || i > 29) $display("[%0t]  ..  bin %2d  gray %b", $time, bin, gray);
            prev_g = gray;
        end
        $display("[%0t]  ok  the counter went once around (31 -> 0 also changes one bit)", $time);
        $display("--- T2 gray2bin(bin2gray(x)) = x for 0..255");
        for (i = 0; i < 256; i = i + 1) begin
            g8 = b2g(i); #1;
            if (b8 !== i) begin errors = errors + 1; if (errors < 10) $display("FAIL gray2bin(%b) = %0d, expected %0d", g8, b8, i); end
        end
        $display("[%0t]  ok  256 values converted back", $time);
        $display("--- T3 random increments, compare with a model");
        @(negedge clk) rst_n = 1'b0; inc = 1'b0; @(negedge clk) rst_n = 1'b1;
        model = 5'd0;
        for (i = 0; i < 300; i = i + 1) begin
            inc = $random; @(posedge clk); if (inc) begin model = model + 5'd1; if (model == 5'd0) wraps = wraps + 1; end
            @(negedge clk);
            if (bin !== model || gray !== b2g(model)) begin errors = errors + 1; $display("[%0t] FAIL bin %0d gray %b, model %0d", $time, bin, gray, model); end
        end
        $display("[%0t]  ok  300 random clocks, %0d wrap-arounds", $time, wraps);
        if (errors == 0) $display("*** STEP 1 PASS ***"); else $display("*** STEP 1 FAIL : %0d error(s) ***", errors);
        $finish;
    end
    initial begin #100000; $display("TIMEOUT  *** FAIL ***"); $finish; end
endmodule
