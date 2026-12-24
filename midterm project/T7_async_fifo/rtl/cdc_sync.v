// ============================================================================
// cdc_sync.v  -  N-bit two flip-flop synchronizer into the clock domain of clk
// T7 asynchronous FIFO  |  Step 2 : building block
//   Use it only for (a) single bits or (b) multi-bit values of which at most ONE
//   bit changes between two samples (Gray-coded pointers). For other multi-bit
//   values the bits can be caught in different clocks -> a value that never existed.
//
//   SIM_META (simulation only, defined by tb/meta_on.v): a bit that changed less
//   than META_WIN ns before the clock edge is caught as a random 0 or 1 - the
//   logic view of a metastable flip-flop that resolved to either side.
// ============================================================================
`ifdef SIM_META
`timescale 1ns/1ps
`endif
module cdc_sync #(
    parameter N = 1
) (
    input  wire         clk,
    input  wire         rst_n,
    input  wire [N-1:0] d,                // from the other clock domain (must come from a flip-flop)
    output wire [N-1:0] q                 // synchronized to clk
);
    reg [N-1:0] s1;                       // stage 1: may go metastable
    reg [N-1:0] s2;                       // stage 2: has a whole clock period to settle
`ifdef SIM_META
    genvar i;
    generate for (i = 0; i < N; i = i + 1) begin : g_meta
        real tchg;
        initial tchg = -1.0e9;
        always @(d[i]) tchg = $realtime;
        always @(posedge clk or negedge rst_n)
            if (!rst_n) s1[i] <= 1'b0;
            else        s1[i] <= ($realtime - tchg < `META_WIN) ? $random : d[i];
    end endgenerate
`else
    always @(posedge clk or negedge rst_n)
        if (!rst_n) s1 <= {N{1'b0}};
        else        s1 <= d;
`endif
    // Second stage: s2 samples s1 one full clock later (asynchronous reset to 0); q is s2.
    always @(posedge clk or negedge rst_n)
        if (!rst_n) s2 <= {N{1'b0}};
        else        s2 <= s1;
    assign q = s2;
endmodule
