// ============================================================================
// tb_step5_random.v  -  Step 5: constrained-random test of the asynchronous FIFO
//   4 phases with different clock ratios and push/pop probabilities (+ random clock
//   changes in phase 4), metastability model on, scoreboard on every pop,
//   level checks (wlevel >= true level >= rlevel), coverage counters, SVA (Verilator/Questa)
//   +define+SEED=n  +define+NWORDS=n
// ============================================================================
`timescale 1ns/1ps
`ifndef SEED
 `define SEED 1
`endif
`ifndef NWORDS
 `define NWORDS 4000
`endif
module tb_step5_random;
    reg wclk = 1'b0, rclk = 1'b0;  real wh = 5.0, rh = 17.0;
    always #(wh) wclk = ~wclk;
    always #(rh) rclk = ~rclk;
    reg wrst_n = 1'b0, rrst_n = 1'b0, winc = 1'b0, rinc = 1'b0;  reg [15:0] wdata = 16'h0;
    wire wfull, rempty, waf, rae;  wire [4:0] wlevel, rlevel;  wire [15:0] rdata;
    async_fifo #(.W(16), .AW(4)) dut (.wclk(wclk), .wrst_n(wrst_n), .winc(winc), .wdata(wdata), .wfull(wfull), .wlevel(wlevel), .walmost_full(waf),
        .rclk(rclk), .rrst_n(rrst_n), .rinc(rinc), .rdata(rdata), .rempty(rempty), .rlevel(rlevel), .ralmost_empty(rae));
    // ---- student addition 3: the rules of fifo_sva.sv, written for Icarus ----
    fifo_checks #(.AW(4)) u_chk (.wclk(wclk), .wrst_n(wrst_n), .winc(winc), .wfull(wfull), .walmost_full(waf), .wgray(dut.wgray), .wlevel(wlevel),
        .rclk(rclk), .rrst_n(rrst_n), .rinc(rinc), .rempty(rempty), .ralmost_empty(rae), .rgray(dut.rgray), .rlevel(rlevel));
`ifdef SVA
    fifo_sva #(.AW(4)) u_sva (.wclk(wclk), .wrst_n(wrst_n), .winc(winc), .wfull(wfull), .wgray(dut.wgray), .wlevel(wlevel),
        .rclk(rclk), .rrst_n(rrst_n), .rinc(rinc), .rempty(rempty), .rgray(dut.rgray), .rlevel(rlevel));
`endif
    integer seed = `SEED, errors = 0, wr_i = 0, rd_i = 0, pw = 50, pr = 90, phase = 0;
    integer cov_full = 0, cov_push_full = 0, cov_empty = 0, cov_pop_empty = 0, cov_max = 0, holes = 0, lvl_err = 0;
    function [15:0] f(input integer k); f = (k * 16'h9E37) ^ (k >> 3) ^ 16'h5A5A; endfunction
    reg running = 1'b1;
    // ---- write side ----
    always @(negedge wclk) if (wrst_n) begin
        winc  = running && ({$random(seed)} % 100 < pw);
        wdata = f(wr_i);
    end
    always @(posedge wclk) if (wrst_n) begin
        if (winc && !wfull) wr_i = wr_i + 1;
        if (wfull) cov_full = cov_full + 1;
        if (winc && wfull) cov_push_full = cov_push_full + 1;
    end
    // ---- read side ----
    always @(negedge rclk) if (rrst_n) rinc = ({$random(seed)} % 100 < pr);
    always @(posedge rclk) if (rrst_n) begin
        if (rinc && !rempty) begin
            if (rdata !== f(rd_i)) begin errors = errors + 1; if (errors < 10) $display("[%0t] FAIL word %0d = %h, expected %h", $time, rd_i, rdata, f(rd_i)); end
            rd_i = rd_i + 1;
        end
        if (rempty) cov_empty = cov_empty + 1;
        if (rinc && rempty) cov_pop_empty = cov_pop_empty + 1;
    end
    // ---- level checks: the writer over-estimates, the reader under-estimates ----
    always @(negedge wclk) if (wrst_n) begin
        if (wr_i - rd_i < 0 || wr_i - rd_i > 16) begin lvl_err = lvl_err + 1; $display("[%0t] FAIL true level %0d", $time, wr_i - rd_i); end
        if (wlevel < wr_i - rd_i) begin lvl_err = lvl_err + 1; if (lvl_err < 5) $display("[%0t] FAIL wlevel %0d < true level %0d", $time, wlevel, wr_i - rd_i); end
        if (wlevel > cov_max) cov_max = wlevel;
    end
    always @(negedge rclk) if (rrst_n)
        if (rlevel > wr_i - rd_i) begin lvl_err = lvl_err + 1; if (lvl_err < 5) $display("[%0t] FAIL rlevel %0d > true level %0d", $time, rlevel, wr_i - rd_i); end
    // ---- student addition 1: coverage of "push and pop in the same instant" ----
    // A push accepted on wclk and a pop accepted on rclk within SIMUL_WIN ns of each other:
    // both pointers change almost together, the hardest case for the two crossings.
    localparam real SIMUL_WIN = 2.0;
    real t_push = -1.0e9, t_pop = -1.0e9;
    integer cov_simul = 0;
    always @(posedge wclk) if (wrst_n && winc && !wfull) begin
        t_push = $realtime;
        if (t_push - t_pop < SIMUL_WIN) cov_simul = cov_simul + 1;
    end
    always @(posedge rclk) if (rrst_n && rinc && !rempty) begin
        t_pop = $realtime;
        if (t_pop - t_push < SIMUL_WIN) cov_simul = cov_simul + 1;
    end
    // ---- student addition 2: assertion "rempty never falls while the write pointer has not changed" ----
    // While rempty = 1 the reader does not pop, so its pointer rgray stays where the FIFO became
    // empty. rempty may fall only after the writer moved: at the falling edge wgray must differ
    // from rgray (it cannot have gone a full 2*DEPTH lap, the FIFO holds only DEPTH words).
    reg rempty_q = 1'b1;
    integer a_empty_fall = 0, cov_empty_fall = 0;
    always @(negedge rclk) if (rrst_n) begin
        if (rempty_q && !rempty) begin
            cov_empty_fall = cov_empty_fall + 1;
            if (dut.wgray === dut.rgray) begin
                a_empty_fall = a_empty_fall + 1;
                if (a_empty_fall < 5) $display("[%0t] ASSERTION a_empty_fall FAILED: rempty fell but wgray = rgray = %b", $time, dut.rgray);
            end
        end
        rempty_q = rempty;
    end
    task run_phase(input real w, input real r, input integer p_w, input integer p_r, input integer words, input [8*40-1:0] name);
        integer start; begin
            phase = phase + 1; wh = w; rh = r; pw = p_w; pr = p_r; start = wr_i;
            $display("[%0t]  ..  phase %0d: %0s (write %0.1f MHz, read %0.1f MHz, p_push %0d%%, p_pop %0d%%)",
                     $time, phase, name, 500.0 / w, 500.0 / r, p_w, p_r);
            while (wr_i < start + words) @(posedge wclk);
        end
    endtask
    initial begin
        $dumpfile("step5.vcd");  $dumpvars(0, tb_step5_random);
        $display("=== async_fifo random test, SEED = %0d, %0d words", `SEED, `NWORDS);
        #50 wrst_n = 1'b1; rrst_n = 1'b1;
        run_phase(5.0, 17.0, 50, 90, `NWORDS / 4, "fast writer, slow reader");
        run_phase(23.0, 4.5, 90, 40, `NWORDS / 4, "slow writer, fast reader");
        run_phase(10.0, 10.37, 60, 60, `NWORDS / 4, "nearly equal clocks");
        phase = phase + 1;
        $display("[%0t]  ..  phase %0d: random clock and probability changes every 2 us", $time, phase);
        while (wr_i < `NWORDS) begin
            wh = 3.0 + {$random(seed)} % 37; rh = 3.0 + {$random(seed)} % 37;
            pw = 10 + {$random(seed)} % 90;  pr = 10 + {$random(seed)} % 90;
            #2000;
        end
        running = 1'b0; pr = 100;
        while (rd_i < wr_i) @(posedge rclk);
        repeat (5) @(posedge rclk);
        $display("=== coverage: full %0d write clocks, push-while-full %0d, empty %0d read clocks, pop-while-empty %0d, max wlevel %0d",
                 cov_full, cov_push_full, cov_empty, cov_pop_empty, cov_max);
        $display("    student checks: push+pop within %0.1f ns %0d times, rempty fell %0d times, a_empty_fall failures %0d",
                 SIMUL_WIN, cov_simul, cov_empty_fall, a_empty_fall);
        holes = (cov_full == 0) + (cov_push_full == 0) + (cov_empty == 0) + (cov_pop_empty == 0) + (cov_max != 16)
              + (cov_simul == 0) + (cov_empty_fall == 0);
        $display("    coverage holes: %0d", holes);
        $display("    %0d words written, %0d read, %0d data mismatches, %0d level errors", wr_i, rd_i, errors, lvl_err);
        if (!rempty || rlevel != 0) begin errors = errors + 1; $display("FAIL FIFO not empty at the end"); end
        u_chk.report;
        if (errors == 0 && lvl_err == 0 && holes == 0 && a_empty_fall == 0 && u_chk.fails == 0) $display("*** STEP 5 PASS ***");
        else $display("*** STEP 5 FAIL : %0d error(s) ***", errors + lvl_err + holes + a_empty_fall + u_chk.fails);
        $finish;
    end
    initial begin #20000000; $display("TIMEOUT - FIFO stuck (full or empty forever)  *** FAIL ***"); $finish; end
endmodule
