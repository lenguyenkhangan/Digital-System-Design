// ============================================================================
// async_fifo.v  -  Asynchronous (dual-clock) FIFO with Gray-coded pointers
// T7 asynchronous FIFO  |  Step 3 : building block
//   write domain (wclk): winc pushes wdata unless wfull; wlevel = entries as seen by the writer
//   read  domain (rclk): rinc pops unless rempty;  rdata = oldest entry (show-ahead)
//   Only the registered Gray pointers cross, each through a 2-FF synchronizer.
//   wfull / wlevel are pessimistic (the read pointer they see is old): never overflow.
//   rempty / rlevel are pessimistic (the write pointer they see is old): never underflow.
//   walmost_full = (wlevel >= AF_LEVEL), ralmost_empty = (rlevel <= AE_LEVEL): early warnings,
//   registered together with the levels and therefore on the same safe side.
// ============================================================================
module async_fifo #(
    parameter W  = 16,
    parameter AW = 4,                     // DEPTH = 2**AW (AW >= 2)
    parameter AF_LEVEL = (1 << AW) - 2,   // almost full : 2 or fewer free places
    parameter AE_LEVEL = 2                // almost empty: 2 or fewer words
) (
    // write domain
    input  wire          wclk,
    input  wire          wrst_n,
    input  wire          winc,
    input  wire [W-1:0]  wdata,
    output reg           wfull,
    output reg  [AW:0]   wlevel,
    output reg           walmost_full,
    // read domain
    input  wire          rclk,
    input  wire          rrst_n,
    input  wire          rinc,
    output wire [W-1:0]  rdata,
    output reg           rempty,
    output reg  [AW:0]   rlevel,
    output reg           ralmost_empty
);
    wire [AW:0] wbin, wgray, wbin_n, wgray_n, rbin, rgray, rbin_n, rgray_n;
    wire [AW:0] wq2_rgray, wq2_rbin, rq2_wgray, rq2_wbin;
    wire [AW:0] wlevel_n = wbin_n - wq2_rbin;      // levels after this clock edge
    wire [AW:0] rlevel_n = rq2_wbin - rbin_n;
    wire        wpush = winc && !wfull;
    wire        rpop  = rinc && !rempty;

    fifo_mem #(.W(W), .AW(AW)) u_mem (.wclk(wclk), .we(wpush), .waddr(wbin[AW-1:0]), .wdata(wdata),
                                      .raddr(rbin[AW-1:0]), .rdata(rdata));
    // ---------------- write domain ----------------
    gray_ptr #(.AW(AW)) u_wptr (.clk(wclk), .rst_n(wrst_n), .inc(wpush), .bin(wbin), .gray(wgray),
                                .bin_next(wbin_n), .gray_next(wgray_n));
    cdc_sync #(.N(AW+1)) u_r2w (.clk(wclk), .rst_n(wrst_n), .d(rgray), .q(wq2_rgray));
    gray2bin #(.N(AW+1)) u_r2w_bin (.g(wq2_rgray), .b(wq2_rbin));
    always @(posedge wclk or negedge wrst_n) begin
        if (!wrst_n) begin
            wfull  <= 1'b0;
            wlevel <= {(AW+1){1'b0}};
            walmost_full <= 1'b0;
        end else begin
            // Full: next write Gray pointer = synchronized read Gray pointer with the two MSBs
            // inverted and the other bits equal (writer one lap ahead, same address).
            wfull  <= (wgray_n == {~wq2_rgray[AW:AW-1], wq2_rgray[AW-2:0]});
            wlevel <= wlevel_n;
            walmost_full <= (wlevel_n >= AF_LEVEL);
        end
    end
    // ---------------- read domain ----------------
    gray_ptr #(.AW(AW)) u_rptr (.clk(rclk), .rst_n(rrst_n), .inc(rpop), .bin(rbin), .gray(rgray),
                                .bin_next(rbin_n), .gray_next(rgray_n));
    cdc_sync #(.N(AW+1)) u_w2r (.clk(rclk), .rst_n(rrst_n), .d(wgray), .q(rq2_wgray));
    gray2bin #(.N(AW+1)) u_w2r_bin (.g(rq2_wgray), .b(rq2_wbin));
    always @(posedge rclk or negedge rrst_n) begin
        if (!rrst_n) begin
            rempty <= 1'b1;
            rlevel <= {(AW+1){1'b0}};
            ralmost_empty <= 1'b1;
        end else begin
            // Empty: next read Gray pointer = synchronized write Gray pointer.
            rempty <= (rgray_n == rq2_wgray);
            rlevel <= rlevel_n;
            ralmost_empty <= (rlevel_n <= AE_LEVEL);
        end
    end
endmodule
