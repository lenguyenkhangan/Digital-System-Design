// ============================================================================
// apb_checks.v  -  APB4 protocol assertions that run in Icarus Verilog
//   Same rules as apb_sva.sv (see fifo_checks.v for how the SVA was rewritten).
//   A rule is counted only in the clocks in which its condition was met.
//   A1 PENABLE only with PSEL            A5 reads drive PSTRB = 0
//   A2 SETUP is followed by ACCESS       A6 no X on PREADY / PSLVERR
//   A3 stable signals in a wait state    A7 no X on PRDATA of a read
//   A4 PENABLE drops after the transfer  A8 PSLVERR only when a transfer completes
// ============================================================================
module apb_checks #(parameter QUIET = 0) (
    input wire        PCLK, PRESETn, PSEL, PENABLE, PWRITE, PREADY, PSLVERR,
    input wire [11:0] PADDR,
    input wire [31:0] PWDATA, PRDATA,
    input wire [3:0]  PSTRB
);
    integer n [1:8], e [1:8], fails = 0, k;
    initial for (k = 1; k <= 8; k = k + 1) begin n[k] = 0; e[k] = 0; end
    task bad(input integer i); begin
        e[i] = e[i] + 1; fails = fails + 1;
        if (!QUIET && e[i] < 4) $display("[%0t] ASSERTION A%0d FAILED", $time, i);
    end endtask
    wire [48:0] bus = {PADDR, PWRITE, PWDATA, PSTRB};
    reg  [48:0] bus_q;  reg setup_q = 1'b0, wait_q = 1'b0, done_q = 1'b0;     // previous clock
    always @(posedge PCLK or negedge PRESETn)
        if (!PRESETn) begin setup_q <= 1'b0; wait_q <= 1'b0; done_q <= 1'b0; end
        else begin
            if (PENABLE)         begin n[1] = n[1] + 1; assert (PSEL === 1'b1) else bad(1); end
            if (setup_q)         begin n[2] = n[2] + 1; assert (PSEL && PENABLE) else bad(2); end
            if (wait_q)          begin n[3] = n[3] + 1; assert (bus === bus_q && PSEL && PENABLE) else bad(3); end
            if (done_q)          begin n[4] = n[4] + 1; assert (PENABLE === 1'b0) else bad(4); end
            if (PSEL && !PWRITE) begin n[5] = n[5] + 1; assert (PSTRB === 4'b0000) else bad(5); end
            if (PSEL && PENABLE) begin n[6] = n[6] + 1; assert (^{PREADY, PSLVERR} !== 1'bx) else bad(6); end
            if (PSEL && PENABLE && PREADY && !PWRITE)
                                 begin n[7] = n[7] + 1; assert (^PRDATA !== 1'bx) else bad(7); end
            if (PSLVERR)         begin n[8] = n[8] + 1; assert (PSEL && PENABLE && PREADY) else bad(8); end
            bus_q   <= bus;
            setup_q <= PSEL && !PENABLE;
            wait_q  <= PSEL && PENABLE && !PREADY;
            done_q  <= PSEL && PENABLE && PREADY;
        end
    task report; begin
        $display("    APB assertions (checked / failed):");
        $display("      A1 PENABLE only with PSEL             %5d / %0d", n[1], e[1]);
        $display("      A2 SETUP is followed by ACCESS        %5d / %0d", n[2], e[2]);
        $display("      A3 signals stable in a wait state     %5d / %0d", n[3], e[3]);
        $display("      A4 PENABLE drops after the transfer   %5d / %0d", n[4], e[4]);
        $display("      A5 PSTRB = 0 on a read                %5d / %0d", n[5], e[5]);
        $display("      A6 no X on PREADY / PSLVERR           %5d / %0d", n[6], e[6]);
        $display("      A7 no X on PRDATA                     %5d / %0d", n[7], e[7]);
        $display("      A8 PSLVERR only in the last clock     %5d / %0d", n[8], e[8]);
    end endtask
endmodule
