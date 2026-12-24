// ============================================================================
// tb_step6_system.v  -  Step 6: the whole system (program -> APB -> apb_fifo -> worker in domain B)
//   clk 50 MHz, clk_b 10 MHz (as ADC_CLK_10 on the DE10-Lite), POP_WAIT = 100 clocks
//   T1 OP = pass: word k read from RX equals k (counting from 0), nothing lost
//   T2 OP = invert: after the words already buffered, every word is inverted
//   T3 pause the worker: RX drains, TX stays full, the count stops
//   T4 resume: the sequence continues without a gap
// ============================================================================
`timescale 1ns/1ps
module tb_step6_system;
    reg clk = 1'b0;  always #10 clk = ~clk;
    reg clk_b = 1'b0;  always #50 clk_b = ~clk_b;
    reg rst_n = 1'b0, pause = 1'b0;  reg [1:0] op = 2'd0;  reg [5:0] pace = 6'd2;
    wire [15:0] rx_word, rx_count;  wire [4:0] tx_level, rx_level;  wire irq, bus_err;
    fifo_system #(.POP_WAIT(32'd100)) dut (.clk(clk), .clk_b(clk_b), .rst_n_async(rst_n), .b_pause(pause), .b_op(op), .b_pace(pace),
        .rx_word(rx_word), .rx_count(rx_count), .tx_level(tx_level), .rx_level(rx_level), .irq(irq), .bus_err(bus_err));
    integer errors = 0, first_inv = -1, k;  reg [15:0] last_cnt = 0;
    always @(posedge clk) if (rx_count != last_cnt) begin
        #1 last_cnt = rx_count; k = rx_count - 1;
        if (first_inv < 0 && rx_word === ~k[15:0]) begin first_inv = k; $display("[%0t]  ..  first inverted word: number %0d", $time, k); end
        if (first_inv < 0 && rx_word !== k[15:0]) begin errors = errors + 1; $display("[%0t] FAIL word %0d = %h", $time, k, rx_word); end
        if (first_inv >= 0 && rx_word !== ~k[15:0]) begin errors = errors + 1; $display("[%0t] FAIL word %0d = %h (expected inverted)", $time, k, rx_word); end
    end
    task wait_words(input integer n); begin while (rx_count < n) @(posedge clk); end endtask
    integer t_cnt;
    initial begin
        $dumpfile("step6.vcd");  $dumpvars(0, tb_step6_system);
        #105 rst_n = 1'b1;
        $display("--- T1 OP = pass, PACE = 8 B clocks");
        wait_words(20);
        $display("[%0t]  ok  20 words, each equal to its number; TX level %0d, RX level %0d", $time, tx_level, rx_level);
        $display("--- T2 OP = invert");
        op = 2'd2;
        wait_words(60);
        if (first_inv < 20 || first_inv > 20 + 34) begin errors = errors + 1; $display("FAIL first inverted word %0d (expected 20 .. 54)", first_inv); end
        else $display("[%0t]  ok  words up to %0d were already buffered (TX + RX FIFO), then all inverted", $time, first_inv - 1);
        $display("--- T3 pause the worker");
        pause = 1'b1;
        #200000;  t_cnt = rx_count;
        #50000;
        if (rx_count != t_cnt) begin errors = errors + 1; $display("FAIL words still arrive while paused"); end
        if (rx_level != 0 || tx_level != 16) begin errors = errors + 1; $display("FAIL paused: TX %0d RX %0d (expected 16 / 0)", tx_level, rx_level); end
        else $display("[%0t]  ok  paused after %0d words: RX drained to 0, TX full (16)", $time, t_cnt);
        $display("--- T4 resume");
        pause = 1'b0;
        wait_words(t_cnt + 20);
        $display("[%0t]  ok  %0d words, sequence continued without a gap", $time, rx_count);
        if (bus_err) begin errors = errors + 1; $display("FAIL bus error"); end
        if (errors == 0) $display("*** STEP 6 PASS ***"); else $display("*** STEP 6 FAIL : %0d error(s) ***", errors);
        $finish;
    end
    initial begin #3000000; $display("TIMEOUT - no words arrive  *** FAIL ***"); $finish; end
endmodule
