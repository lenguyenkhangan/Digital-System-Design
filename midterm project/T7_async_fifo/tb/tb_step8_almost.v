// ============================================================================
// tb_step8_almost.v  -  Step 8: almost-full / almost-empty flags of async_fifo
//   T1 fill and drain one word at a time: levels at which the flags change
//   T2 random clocks and traffic, two sizes at the same time (16 words 14/2, 8 words 5/3)
//      safe side : true level >= AF_LEVEL -> walmost_full = 1
//                  true level <= AE_LEVEL -> ralmost_empty = 1
//      assertions F1..F10 of fifo_checks.v in both sizes
// ============================================================================
`timescale 1ns/1ps
`ifndef SEED
 `define SEED 1
`endif
module tb_step8_almost;
    reg wclk = 1'b0, rclk = 1'b0;  real wh = 10.0, rh = 15.0;
    always #(wh) wclk = ~wclk;
    always #(rh) rclk = ~rclk;
    reg rst_n = 1'b0, winc = 1'b0, rinc = 1'b0;  reg [15:0] wdata = 16'h0;
    // ---- size A: 16 words, default levels 14 / 2 ----
    wire wfull, waf, rempty, rae;  wire [4:0] wlevel, rlevel;  wire [15:0] rdata;
    async_fifo #(.W(16), .AW(4)) dut (.wclk(wclk), .wrst_n(rst_n), .winc(winc), .wdata(wdata), .wfull(wfull), .wlevel(wlevel),
        .walmost_full(waf), .rclk(rclk), .rrst_n(rst_n), .rinc(rinc), .rdata(rdata), .rempty(rempty), .rlevel(rlevel), .ralmost_empty(rae));
    fifo_checks #(.AW(4)) u_chk (.wclk(wclk), .wrst_n(rst_n), .winc(winc), .wfull(wfull), .walmost_full(waf), .wgray(dut.wgray), .wlevel(wlevel),
        .rclk(rclk), .rrst_n(rst_n), .rinc(rinc), .rempty(rempty), .ralmost_empty(rae), .rgray(dut.rgray), .rlevel(rlevel));
    // ---- size B: 8 words, levels 5 / 3 ----
    wire wfull_b, waf_b, rempty_b, rae_b;  wire [3:0] wlevel_b, rlevel_b;  wire [15:0] rdata_b;
    async_fifo #(.W(16), .AW(3), .AF_LEVEL(5), .AE_LEVEL(3)) dut_b (.wclk(wclk), .wrst_n(rst_n), .winc(winc), .wdata(wdata), .wfull(wfull_b), .wlevel(wlevel_b),
        .walmost_full(waf_b), .rclk(rclk), .rrst_n(rst_n), .rinc(rinc), .rdata(rdata_b), .rempty(rempty_b), .rlevel(rlevel_b), .ralmost_empty(rae_b));
    fifo_checks #(.AW(3), .AF_LEVEL(5), .AE_LEVEL(3)) u_chk_b (.wclk(wclk), .wrst_n(rst_n), .winc(winc), .wfull(wfull_b), .walmost_full(waf_b), .wgray(dut_b.wgray), .wlevel(wlevel_b),
        .rclk(rclk), .rrst_n(rst_n), .rinc(rinc), .rempty(rempty_b), .ralmost_empty(rae_b), .rgray(dut_b.rgray), .rlevel(rlevel_b));

    integer errors = 0, seed = `SEED, i, pw = 50, pr = 50, wa = 0, ra = 0, wb = 0, rb = 0;
    integer c_af = 0, c_ae = 0, c_af_b = 0, c_ae_b = 0, c_early = 0, c_late = 0;
    // ---- true levels, counted outside the design ----
    always @(posedge wclk) if (rst_n && winc) begin if (!wfull) wa = wa + 1; if (!wfull_b) wb = wb + 1; end
    always @(posedge rclk) if (rst_n && rinc) begin if (!rempty) ra = ra + 1; if (!rempty_b) rb = rb + 1; end
    always @(negedge wclk) if (rst_n) begin
        if (wa - ra >= 14) begin c_af   = c_af + 1;   if (!waf)   begin errors = errors + 1; $display("[%0t] FAIL true level %0d, walmost_full = 0", $time, wa - ra); end end
        if (wb - rb >= 5)  begin c_af_b = c_af_b + 1; if (!waf_b) begin errors = errors + 1; $display("[%0t] FAIL B true level %0d, walmost_full = 0", $time, wb - rb); end end
        if (wa - ra < 14 && waf) c_early = c_early + 1;       // flag still up although a word already left
    end
    always @(negedge rclk) if (rst_n) begin
        if (wa - ra <= 2) begin c_ae   = c_ae + 1;   if (!rae)   begin errors = errors + 1; $display("[%0t] FAIL true level %0d, ralmost_empty = 0", $time, wa - ra); end end
        if (wb - rb <= 3) begin c_ae_b = c_ae_b + 1; if (!rae_b) begin errors = errors + 1; $display("[%0t] FAIL B true level %0d, ralmost_empty = 0", $time, wb - rb); end end
        if (wa - ra > 2 && rae) c_late = c_late + 1;
    end
    // ---- random traffic ----
    reg rnd = 1'b0;
    always @(negedge wclk) if (rnd) begin winc = ({$random(seed)} % 100 < pw); wdata = $random(seed); end
    always @(negedge rclk) if (rnd) rinc = ({$random(seed)} % 100 < pr);

    initial begin
        $dumpfile("step8.vcd");  $dumpvars(0, tb_step8_almost);
        #45 rst_n = 1'b1;
        #1 if (waf || !rae) begin errors = errors + 1; $display("FAIL reset state"); end
        else $display("[%0t]  ok  after reset: walmost_full = 0, ralmost_empty = 1", $time);
        $display("--- T1 fill to 16 words, then drain");
        for (i = 1; i <= 16; i = i + 1) begin
            @(negedge wclk) begin winc = 1'b1; wdata = i; end
            @(negedge wclk) winc = 1'b0;
            if (waf !== (i >= 14)) begin errors = errors + 1; $display("[%0t] FAIL walmost_full = %b after %0d pushes", $time, waf, i); end
            if (i == 14) $display("[%0t]  ok  walmost_full rises right after push 14", $time);
        end
        repeat (6) @(negedge rclk);
        if (rae) begin errors = errors + 1; $display("FAIL ralmost_empty with 16 words"); end
        for (i = 15; i >= 0; i = i - 1) begin
            @(negedge rclk) rinc = 1'b1;
            @(negedge rclk) rinc = 1'b0;
            if (rae !== (i <= 2)) begin errors = errors + 1; $display("[%0t] FAIL ralmost_empty = %b with %0d words left", $time, rae, i); end
            if (i == 2) $display("[%0t]  ok  ralmost_empty rises right after the pop that leaves 2 words", $time);
        end
        repeat (6) @(negedge wclk);
        if (waf) begin errors = errors + 1; $display("FAIL walmost_full with an empty FIFO"); end
        $display("--- T2 random clocks and traffic, SEED = %0d", `SEED);
        rnd = 1'b1;
        repeat (150) begin
            wh = 3.0 + {$random(seed)} % 37;  rh = 3.0 + {$random(seed)} % 37;
            pw = 10 + {$random(seed)} % 90;   pr = 10 + {$random(seed)} % 90;
            #2000;
        end
        rnd = 1'b0;  winc = 1'b0;  rinc = 1'b0;
        $display("    %0d words (16-word FIFO), %0d words (8-word FIFO)", wa, wb);
        $display("    true level >= 14: %0d clocks, true level <= 2: %0d clocks (8-word FIFO: %0d, %0d)", c_af, c_ae, c_af_b, c_ae_b);
        $display("    flags on the safe side: walmost_full still 1 for %0d clocks, ralmost_empty still 1 for %0d clocks", c_early, c_late);
        if (c_af == 0 || c_ae == 0 || c_af_b == 0 || c_ae_b == 0 || c_early == 0 || c_late == 0) begin errors = errors + 1; $display("FAIL coverage hole"); end
        u_chk.report;
        $display("    8-word FIFO: %0d assertion failures", u_chk_b.fails);
        errors = errors + u_chk.fails + u_chk_b.fails;
        if (errors == 0) $display("*** STEP 8 PASS ***"); else $display("*** STEP 8 FAIL : %0d error(s) ***", errors);
        $finish;
    end
endmodule
