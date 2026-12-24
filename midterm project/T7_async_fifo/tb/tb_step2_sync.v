// ============================================================================
// tb_step2_sync.v  -  Step 2: the 2-FF synchronizer and why pointers are Gray-coded
//   T1 latency: q follows d after exactly two rising edges of clk; reset clears it
//   T2 a counter in domain A (20 ns) is sent to domain B (clock 13.3 ns, drifting)
//      both as Gray code and as plain binary, with the metastability model on:
//      every Gray sample must be a value the counter really had (the old or the new one),
//      the binary crossing produces values that never existed.
// ============================================================================
`timescale 1ns/1ps
module tb_step2_sync;
    // ---------------- T1: one clock ----------------
    reg clk = 1'b0;  always #10 clk = ~clk;
    reg rst_n = 1'b0;  reg [3:0] d = 4'h0;  wire [3:0] q;
    cdc_sync #(.N(4)) u_lat (.clk(clk), .rst_n(rst_n), .d(d), .q(q));
    // ---------------- T2: two clocks ----------------
    reg clk_b = 1'b0;  real half_b = 6.65;  always #(half_b) clk_b = ~clk_b;
    reg inc = 1'b0;
    wire [4:0] a_bin, a_gray, a_bn, a_gn, b_gray, b_bin_direct, b_from_gray;
    gray_ptr #(.AW(4)) u_cnt (.clk(clk), .rst_n(rst_n), .inc(inc), .bin(a_bin), .gray(a_gray), .bin_next(a_bn), .gray_next(a_gn));
    cdc_sync #(.N(5)) u_sg (.clk(clk_b), .rst_n(rst_n), .d(a_gray), .q(b_gray));
    cdc_sync #(.N(5)) u_sb (.clk(clk_b), .rst_n(rst_n), .d(a_bin),  .q(b_bin_direct));
    gray2bin #(.N(5)) u_cv (.g(b_gray), .b(b_from_gray));
    integer errors = 0, i, samples = 0, bad_gray = 0, bad_bin = 0;
    reg [4:0] hist [0:7];                 // the last 8 values of the counter (domain A)
    always @(posedge clk) if (rst_n) begin
        for (i = 7; i > 0; i = i - 1) hist[i] <= hist[i-1];
        hist[0] <= a_bin;
    end
    function seen(input [4:0] v); integer k; begin seen = (v == a_bin); for (k = 0; k < 8; k = k + 1) if (hist[k] == v) seen = 1'b1; end endfunction
    reg [4:0] prev_g;
    reg t2 = 1'b0;
    always @(posedge clk_b) if (t2) begin
        #0.1;
        samples = samples + 1;
        if (!seen(b_from_gray)) bad_gray = bad_gray + 1;
        if (b_from_gray !== prev_g && b_from_gray !== prev_g + 5'd1 && b_from_gray !== prev_g + 5'd2 && b_from_gray !== prev_g + 5'd3) bad_gray = bad_gray + 1;
        if (!seen(b_bin_direct)) bad_bin = bad_bin + 1;
        prev_g = b_from_gray;
    end
    initial begin
        $dumpfile("step2.vcd");  $dumpvars(0, tb_step2_sync);
        for (i = 0; i < 8; i = i + 1) hist[i] = 5'd0;
        prev_g = 5'd0;
        $display("--- T1 latency and reset");
        #25 rst_n = 1'b1;
        @(negedge clk) d = 4'hA;
        @(posedge clk) #1 if (q !== 4'h0) begin errors = errors + 1; $display("[%0t] FAIL q changed after one edge", $time); end
        @(posedge clk) #1 if (q !== 4'hA) begin errors = errors + 1; $display("[%0t] FAIL q = %h after two edges (exp A)", $time, q); end
        else $display("[%0t]  ok  q = A two clocks after d changed", $time);
        rst_n = 1'b0; #1 if (q !== 4'h0) begin errors = errors + 1; $display("FAIL reset does not clear q"); end
        #20 rst_n = 1'b1;
        $display("--- T2 crossing a counter A (20 ns) -> B (13.3 ns, drifting), metastability model on");
        @(negedge clk) inc = 1'b1;  t2 = 1'b1;
        repeat (1500) begin @(negedge clk); inc = ($random % 4) != 0; end
        half_b = 17.35;                   // B slower than A
        repeat (1500) begin @(negedge clk); inc = ($random % 4) != 0; end
        inc = 1'b0;  repeat (10) @(posedge clk_b);  t2 = 1'b0;
        $display("[%0t]  ..  %0d samples in domain B", $time, samples);
        $display("[%0t]  ..  Gray pointer : %0d impossible values", $time, bad_gray);
        $display("[%0t]  ..  binary value : %0d impossible values (expected > 0: several bits change at once)", $time, bad_bin);
        if (bad_gray != 0) begin errors = errors + 1; $display("FAIL the Gray crossing produced values the counter never had"); end
        if (bad_bin == 0) begin errors = errors + 1; $display("FAIL the metastability model is not active (no binary corruption)"); end
        if (b_from_gray !== a_bin) begin errors = errors + 1; $display("FAIL final value %0d, sender %0d", b_from_gray, a_bin); end
        else $display("[%0t]  ok  after the sender stops, B sees the final value %0d", $time, a_bin);
        if (errors == 0) $display("*** STEP 2 PASS ***"); else $display("*** STEP 2 FAIL : %0d error(s) ***", errors);
        $finish;
    end
    initial begin #400000; $display("TIMEOUT  *** FAIL ***"); $finish; end
endmodule
