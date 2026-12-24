// ============================================================================
// fifo_checks.v  -  Assertions for async_fifo that run in Icarus Verilog
//   Rules F1..F8 are the rules of fifo_sva.sv. Icarus has no concurrent assertions
//   (assert property), so each rule is an immediate assert in a clocked block, and
//   $past / |=> are replaced by registers with the value of the previous clock.
//   "At most one bit changed" is written as (d & (d - 1)) == 0, because $countones of an
//   expression returns wrong numbers in our Icarus version (12.0 devel).
//   Rules F9 and F10 check the almost-full / almost-empty flags.
//   Passive: only inputs. n[i] = how often rule i was checked, e[i] = failures.
//   F4 and F8 count only the clocks in which their condition was met.
// ============================================================================
module fifo_checks #(
    parameter AW = 4, parameter AF_LEVEL = (1 << AW) - 2, parameter AE_LEVEL = 2, parameter QUIET = 0
) (
    input wire        wclk, wrst_n, winc, wfull, walmost_full,
    input wire [AW:0] wgray, wlevel,
    input wire        rclk, rrst_n, rinc, rempty, ralmost_empty,
    input wire [AW:0] rgray, rlevel
);
    localparam DEPTH = 1 << AW;
    integer n [1:10], e [1:10], fails = 0, k;
    initial for (k = 1; k <= 10; k = k + 1) begin n[k] = 0; e[k] = 0; end
    task bad(input integer i); begin
        e[i] = e[i] + 1; fails = fails + 1;
        if (!QUIET && e[i] < 4) $display("[%0t] ASSERTION F%0d FAILED", $time, i);
    end endtask

    // ---- write domain ----
    reg  [AW:0] wgray_q;  reg wv = 1'b0, wblk = 1'b0;     // previous clock
    wire [AW:0] wd = wgray ^ wgray_q;                     // changed bits
    always @(posedge wclk or negedge wrst_n)
        if (!wrst_n) begin wv <= 1'b0; wblk <= 1'b0; end
        else begin
            if (wv) begin
                n[1] = n[1] + 1;  assert ((wd & (wd - 1'b1)) == 0)              else bad(1);
            end
            n[2] = n[2] + 1;      assert (wlevel <= DEPTH)                        else bad(2);
            n[3] = n[3] + 1;      assert (wfull === (wlevel == DEPTH))            else bad(3);
            if (wblk) begin
                n[4] = n[4] + 1;  assert (wgray === wgray_q)                      else bad(4);
            end
            n[9] = n[9] + 1;      assert (walmost_full === (wlevel >= AF_LEVEL))  else bad(9);
            wgray_q <= wgray;  wv <= 1'b1;  wblk <= winc && wfull;
        end
    // ---- read domain ----
    reg  [AW:0] rgray_q;  reg rv = 1'b0, rblk = 1'b0;
    wire [AW:0] rd = rgray ^ rgray_q;
    always @(posedge rclk or negedge rrst_n)
        if (!rrst_n) begin rv <= 1'b0; rblk <= 1'b0; end
        else begin
            if (rv) begin
                n[5] = n[5] + 1;  assert ((rd & (rd - 1'b1)) == 0)              else bad(5);
            end
            n[6] = n[6] + 1;      assert (rlevel <= DEPTH)                        else bad(6);
            n[7] = n[7] + 1;      assert (rempty === (rlevel == 0))               else bad(7);
            if (rblk) begin
                n[8] = n[8] + 1;  assert (rgray === rgray_q)                      else bad(8);
            end
            n[10] = n[10] + 1;    assert (ralmost_empty === (rlevel <= AE_LEVEL)) else bad(10);
            rgray_q <= rgray;  rv <= 1'b1;  rblk <= rinc && rempty;
        end

    task report; begin
        $display("    FIFO assertions (checked / failed):");
        $display("      F1  write Gray pointer changes at most 1 bit   %6d / %0d", n[1], e[1]);
        $display("      F2  wlevel <= DEPTH                            %6d / %0d", n[2], e[2]);
        $display("      F3  wfull = (wlevel == DEPTH)                  %6d / %0d", n[3], e[3]);
        $display("      F4  write pointer stays while full             %6d / %0d", n[4], e[4]);
        $display("      F5  read Gray pointer changes at most 1 bit    %6d / %0d", n[5], e[5]);
        $display("      F6  rlevel <= DEPTH                            %6d / %0d", n[6], e[6]);
        $display("      F7  rempty = (rlevel == 0)                     %6d / %0d", n[7], e[7]);
        $display("      F8  read pointer stays while empty             %6d / %0d", n[8], e[8]);
        $display("      F9  walmost_full = (wlevel >= %0d)              %6d / %0d", AF_LEVEL, n[9], e[9]);
        $display("      F10 ralmost_empty = (rlevel <= %0d)              %6d / %0d", AE_LEVEL, n[10], e[10]);
    end endtask
endmodule
