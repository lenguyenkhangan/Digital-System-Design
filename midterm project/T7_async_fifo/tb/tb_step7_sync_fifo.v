// ============================================================================
// tb_step7_sync_fifo.v  -  Self-checking testbench for rtl/sync_fifo.v
// T7 extension: synchronous FIFO
//   Two configurations are tested at the same time (parameters really work):
//     u_a : W = 16, AW = 4 (16 deep), AF_LEVEL = 14, AE_LEVEL = 2   (defaults)
//     u_b : W =  8, AW = 3 ( 8 deep), AF_LEVEL =  6, AE_LEVEL = 1
//   A reference model (circular queue) is updated on every clock; EVERY clock the
//   checker compares count, full, empty, almost_full, almost_empty, ovf, unf and
//   (when not empty) rdata with the model. Directed tests first, then random traffic
//   with changing push/pop probabilities, then a coverage table.
//   Options: -DSEED=n  -DNCYC=n (random clocks per configuration)
// ============================================================================
`timescale 1ns/1ps
`ifndef SEED
`define SEED 1
`endif
`ifndef NCYC
`define NCYC 20000
`endif

module sync_fifo_checker #(
    parameter W = 16, parameter AW = 4, parameter AF = 14, parameter AE = 2,
    parameter [7:0] NAME = "A", parameter integer SEED = 1, parameter integer NCYC = 20000
) (
    output reg         done,
    output integer     errors,
    output integer     holes
);
    localparam integer DEPTH = 1 << AW;
    reg clk = 1'b0;  always #5 clk = ~clk;            // 100 MHz
    reg rst_n = 1'b0, winc = 1'b0, rinc = 1'b0;
    reg  [W-1:0] wdata = {W{1'b0}};
    wire [W-1:0] rdata;
    wire [AW:0]  count;
    wire full, empty, afull, aempty, ovf, unf;

    sync_fifo #(.W(W), .AW(AW), .AF_LEVEL(AF), .AE_LEVEL(AE)) dut (
        .clk(clk), .rst_n(rst_n), .winc(winc), .wdata(wdata), .rinc(rinc), .rdata(rdata),
        .count(count), .full(full), .empty(empty), .almost_full(afull), .almost_empty(aempty),
        .ovf(ovf), .unf(unf));

    // ---------------- reference model ----------------
    reg [W-1:0] q [0:DEPTH-1];
    integer head, tail, mcount, seed;
    integer n_push, n_pop;
    // coverage counters
    integer c_full, c_empty, c_af, c_ae, c_ovf, c_unf, c_both, c_both_full, c_both_empty, c_wrap;

    task check;
        reg e_full, e_empty, e_af, e_ae, e_ovf, e_unf;
        begin
            e_full  = (mcount == DEPTH);   e_empty = (mcount == 0);
            e_af    = (mcount >= AF);      e_ae    = (mcount <= AE);
            e_ovf   = winc && e_full;      e_unf   = rinc && e_empty;
            if (count !== mcount || full !== e_full || empty !== e_empty || afull !== e_af ||
                aempty !== e_ae || ovf !== e_ovf || unf !== e_unf) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("[%0t] FAIL %s: count %0d/%0d full %b/%b empty %b/%b af %b/%b ae %b/%b ovf %b/%b unf %b/%b (dut/model)",
                             $time, NAME, count, mcount, full, e_full, empty, e_empty, afull, e_af,
                             aempty, e_ae, ovf, e_ovf, unf, e_unf);
            end
            if (!e_empty && rdata !== q[head]) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("[%0t] FAIL %s: rdata %h, model head %h (word %0d)", $time, NAME, rdata, q[head], n_pop);
            end
            // coverage
            if (e_full)  c_full  = c_full + 1;
            if (e_empty) c_empty = c_empty + 1;
            if (e_af && !e_full)   c_af = c_af + 1;
            if (e_ae && !e_empty)  c_ae = c_ae + 1;
            if (e_ovf) c_ovf = c_ovf + 1;
            if (e_unf) c_unf = c_unf + 1;
            if (winc && rinc && !e_full && !e_empty) c_both = c_both + 1;
            if (winc && rinc && e_full)  c_both_full  = c_both_full + 1;
            if (winc && rinc && e_empty) c_both_empty = c_both_empty + 1;
        end
    endtask

    task model_update;                              // called right after the clock edge
        reg do_push, do_pop;
        begin
            do_push = winc && (mcount != DEPTH);
            do_pop  = rinc && (mcount != 0);
            if (do_pop) begin
                head = (head + 1) % DEPTH;  n_pop = n_pop + 1;
                if (head == 0) c_wrap = c_wrap + 1;
            end
            if (do_push) begin
                q[tail] = wdata;  tail = (tail + 1) % DEPTH;  n_push = n_push + 1;
            end
            mcount = mcount + do_push - do_pop;
        end
    endtask

    // one clock: drive on the falling edge, check the settled outputs, model at the rising edge
    task cyc(input w, input r);
        begin
            @(negedge clk);  winc = w;  rinc = r;  wdata = $random(seed);
            #1 check;
            @(posedge clk);  #0 model_update;
        end
    endtask

    integer i, k, pw, pr;
    initial begin
        done = 1'b0;  errors = 0;  holes = 0;  seed = SEED;
        head = 0; tail = 0; mcount = 0; n_push = 0; n_pop = 0;
        c_full = 0; c_empty = 0; c_af = 0; c_ae = 0; c_ovf = 0; c_unf = 0;
        c_both = 0; c_both_full = 0; c_both_empty = 0; c_wrap = 0;
        repeat (3) @(negedge clk);
        #1 check;                                     // reset values (rst_n still low)
        $display("[%0t]  ok  %s: reset -> empty = 1, almost_empty = 1, count = 0", $time, NAME);
        rst_n = 1'b1;

        $display("--- %s T1 fill to full (%0d words): almost_full at %0d, full at %0d", NAME, DEPTH, AF, DEPTH);
        for (i = 0; i < DEPTH; i = i + 1) cyc(1'b1, 1'b0);
        cyc(1'b0, 1'b0);
        $display("[%0t]  %s  %s: count = %0d, full = %b, almost_full = %b", $time,
                 (full && afull && count == DEPTH) ? "ok" : "!!", NAME, count, full, afull);

        $display("--- %s T2 push while full is dropped (ovf), push + pop while full", NAME);
        cyc(1'b1, 1'b0);  cyc(1'b1, 1'b0);  cyc(1'b1, 1'b1);  cyc(1'b0, 1'b0);

        $display("--- %s T3 drain in order (rdata checked every clock)", NAME);
        for (i = 0; i < DEPTH + 2; i = i + 1) cyc(1'b0, 1'b1);
        $display("[%0t]  %s  %s: empty again, %0d words pushed, %0d popped", $time,
                 (empty && count == 0) ? "ok" : "!!", NAME, n_push, n_pop);

        $display("--- %s T4 pop while empty (unf), push + pop while empty, push + pop at mid level", NAME);
        cyc(1'b0, 1'b1);  cyc(1'b1, 1'b1);  cyc(1'b1, 1'b0);  cyc(1'b1, 1'b0);
        for (i = 0; i < 6; i = i + 1) cyc(1'b1, 1'b1);
        for (i = 0; i < DEPTH; i = i + 1) cyc(1'b0, 1'b1);

        $display("--- %s T5 random traffic, %0d clocks, push/pop probability changes every 200 clocks", NAME, NCYC);
        pw = 50; pr = 50;
        for (k = 0; k < NCYC; k = k + 1) begin
            if (k % 200 == 0) begin
                case ($unsigned($random(seed)) % 4)
                    0: begin pw = 90; pr = 30; end           // fills up
                    1: begin pw = 30; pr = 90; end           // stays near empty
                    2: begin pw = 60; pr = 60; end           // middle, many push+pop
                    default: begin pw = 95; pr = 95; end     // both busy
                endcase
            end
            cyc(($unsigned($random(seed)) % 100) < pw, ($unsigned($random(seed)) % 100) < pr);
        end

        $display("=== %s coverage: full %0d, empty %0d, almost_full %0d, almost_empty %0d clocks", NAME, c_full, c_empty, c_af, c_ae);
        $display("    push-while-full %0d, pop-while-empty %0d, push+pop %0d (at full %0d, at empty %0d), pointer wraps %0d",
                 c_ovf, c_unf, c_both, c_both_full, c_both_empty, c_wrap);
        holes = (c_full == 0) + (c_empty == 0) + (c_af == 0) + (c_ae == 0) + (c_ovf == 0) + (c_unf == 0)
              + (c_both == 0) + (c_both_full == 0) + (c_both_empty == 0) + (c_wrap == 0);
        $display("    coverage holes: %0d", holes);
        $display("    %0d words written, %0d read, %0d errors", n_push, n_pop, errors);
        done = 1'b1;
    end
endmodule

module tb_step7_sync_fifo;
    wire done_a, done_b;
    integer err_a, err_b, hol_a, hol_b;
    sync_fifo_checker #(.W(16), .AW(4), .AF(14), .AE(2), .NAME("A"), .SEED(`SEED),     .NCYC(`NCYC))
        u_a (.done(done_a), .errors(err_a), .holes(hol_a));
    sync_fifo_checker #(.W(8),  .AW(3), .AF(6),  .AE(1), .NAME("B"), .SEED(`SEED + 7), .NCYC(`NCYC))
        u_b (.done(done_b), .errors(err_b), .holes(hol_b));
    initial begin
        $dumpfile("step7.vcd");
        $dumpvars(0, tb_step7_sync_fifo);
        $display("=== sync_fifo test, SEED = %0d, %0d random clocks per configuration", `SEED, `NCYC);
        $display("    A: W=16 DEPTH=16 AF=14 AE=2    B: W=8 DEPTH=8 AF=6 AE=1");
        wait (done_a === 1'b1 && done_b === 1'b1);
        #20;
        if (err_a + err_b == 0 && hol_a + hol_b == 0) $display("*** STEP 7 (sync FIFO) PASS ***");
        else $display("*** STEP 7 (sync FIFO) FAIL : %0d error(s), %0d coverage hole(s) ***", err_a + err_b, hol_a + hol_b);
        $finish;
    end
endmodule
