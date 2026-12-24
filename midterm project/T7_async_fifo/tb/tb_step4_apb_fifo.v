// ============================================================================
// tb_step4_apb_fifo.v  -  Step 4: directed tests of apb_fifo over APB (PCLK 20 ns, clk_b 33 ns)
// ============================================================================
`timescale 1ns/1ps
module tb_step4_apb_fifo;
    `include "tb_apb_fifo_dut.vh"
    `include "apb_bfm.vh"
    integer errors = 0, i;  reg [31:0] rd;  reg e;
    task wr(input [11:0] a, input [31:0] d); begin apb_write(a, d, 4'hF, e); if (e) begin errors = errors + 1; $display("[%0t] FAIL PSLVERR on write @%h", $time, a); end end endtask
    task chk(input [11:0] a, input [31:0] mask, input [31:0] exp, input [8*34-1:0] msg);
        begin apb_read(a, rd, e);
            if ((rd & mask) !== exp || e) begin errors = errors + 1; $display("[%0t] FAIL %0s: @%h = %h (exp %h under mask %h)", $time, msg, a, rd, exp, mask); end
            else $display("[%0t]  ok  %-34s @%h = %h", $time, msg, a, rd);
        end
    endtask
    task settle; begin repeat (12) @(posedge clk_b); repeat (4) @(posedge PCLK); end endtask
    initial begin
        $dumpfile("step4.vcd");  $dumpvars(0, tb_step4_apb_fifo);
        #45 PRESETn = 1'b1; rst_b_n = 1'b1;
        $display("--- T1 reset values");
        chk(ID_REG, 32'hFFFFFFFF, 32'h46494631, "ID = FIF1");
        chk(STATUS, 32'h3F_1F1F, 32'h0A_0000, "STATUS: TX_EMPTY, RX_EMPTY");
        chk(CTRL, 32'hFFFF, 32'h0001, "CTRL: B_EN = 1, OP 0, PACE 0");
        chk(THRESH, 32'h1F1F, 32'h0C04, "THRESH: TX_LOW 4, RX_HIGH 12");
        $display("--- T2 four words through the worker (OP = pass)");
        for (i = 0; i < 4; i = i + 1) wr(TXDATA, 32'hBEEF_0100 + i);
        settle;
        chk(STATUS, 32'h1F1F, 32'h0400, "RX_LEVEL 4, TX_LEVEL 0");
        for (i = 0; i < 4; i = i + 1) chk(RXDATA, 32'hFFFF_FFFF, 32'h8000_0100 + i, "VALID + word (upper half dropped)");
        chk(RXDATA, 32'hFFFF_FFFF, 32'h0000_0000, "empty: VALID = 0");
        chk(STATUS, 32'h20_0000, 32'h20_0000, "RX_UNF set by the empty read");
        $display("--- T3 OP = +1, invert, swap");
        for (i = 1; i < 4; i = i + 1) begin
            wr(CTRL, 32'h0001 | (i << 1)); settle;
            wr(TXDATA, 32'h1234); settle;
            chk(RXDATA, 32'h8000_FFFF, 32'h8000_0000 | f_op(i, 16'h1234), "transformed word");
        end
        $display("--- T4 worker stopped: TX fills, TX_OVF, thresholds, interrupts");
        wr(CTRL, 32'h0000); settle; wr(INT_STAT, 32'h8);
        wr(INT_EN, 32'hF);
        if (!irq) begin errors = errors + 1; $display("FAIL no TX_LOW interrupt with an empty TX FIFO"); end
        for (i = 0; i < 17; i = i + 1) wr(TXDATA, i);
        chk(STATUS, 32'h31_001F, 32'h11_0010, "TX_FULL, TX_LEVEL 16, TX_OVF");
        chk(INT_STAT, 32'hF, 32'h8, "only ERR (TX not low, RX empty)");
        wr(INT_STAT, 32'h8);
        chk(INT_STAT, 32'hF, 32'h0, "ERR cleared by W1C");
        if (irq) begin errors = errors + 1; $display("FAIL irq still high"); end
        $display("--- T5 restart with PACE = 3: RX fills to RX_HIGH, order kept");
        wr(THRESH, 32'h0A04);              // RX_HIGH = 10
        wr(CTRL, 32'h0301); 
        repeat (10 * 4 + 12) @(posedge clk_b); repeat (4) @(posedge PCLK);
        chk(INT_STAT, 32'h5, 32'h5, "RX_AVAIL + RX_HIGH");
        settle; repeat (30) @(posedge clk_b);
        chk(STATUS, 32'h04_1F1F, 32'h04_1000, "RX_FULL, RX 16, TX 0");
        for (i = 0; i < 16; i = i + 1) begin apb_read(RXDATA, rd, e);
            if (rd !== (32'h8000_0000 | i)) begin errors = errors + 1; $display("[%0t] FAIL RX word %0d = %h", $time, i, rd); end end
        $display("[%0t]  ok  16 words 0..15 read back in order (the 17th push was dropped)", $time);
        if (b_moved !== 16'd23) begin errors = errors + 1; $display("FAIL b_moved = %0d (exp 4 + 3 + 16 = 23)", b_moved); end
        else $display("[%0t]  ok  the worker moved 4 + 3 + 16 = 23 words", $time);
        $display("--- T6 back-pressure: RX full stops the worker, TX keeps the rest");
        wr(CTRL, 32'h0001);
        for (i = 0; i < 16; i = i + 1) wr(TXDATA, 32'h40 + i);
        settle; settle;
        for (i = 16; i < 24; i = i + 1) wr(TXDATA, 32'h40 + i);
        settle; settle;
        chk(STATUS, 32'h04_1F1F, 32'h04_1008, "RX_FULL, RX 16, TX 8 (worker waits)");
        for (i = 0; i < 24; i = i + 1) begin apb_read(RXDATA, rd, e);
            if (rd !== (32'h8000_0040 + i)) begin errors = errors + 1; $display("[%0t] FAIL RX word %0d = %h", $time, i, rd); end
            if (i == 15) begin settle; settle; end end
        $display("[%0t]  ok  24 words in order: the 8 waiting words moved when RX had room", $time);
        $display("--- T7 errors and strobes");
        apb_write(STATUS, 0, 4'hF, e); if (!e) begin errors = errors + 1; $display("FAIL no PSLVERR on STATUS write"); end
        apb_read(12'h020, rd, e);      if (!e) begin errors = errors + 1; $display("FAIL no PSLVERR at 0x020"); end
        apb_write(THRESH, 32'h0000_1F00, 4'h2, e);
        chk(THRESH, 32'h1F1F, 32'h1F04, "PSTRB = 0010 writes only byte 1");
        $display("[%0t]  ok  PSLVERR on a STATUS write and at 0x020", $time);
        u_chk.report;  errors = errors + u_chk.fails;
        if (errors == 0) $display("*** STEP 4 PASS ***"); else $display("*** STEP 4 FAIL : %0d error(s) ***", errors);
        $finish;
    end
    initial begin #400000; $display("TIMEOUT - the bus or the worker is stuck  *** FAIL ***"); $finish; end
endmodule
