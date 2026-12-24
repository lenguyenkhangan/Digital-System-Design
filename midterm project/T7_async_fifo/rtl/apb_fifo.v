// ============================================================================
// apb_fifo.v  -  APB4 peripheral with two asynchronous FIFOs to a second clock domain
// T7 asynchronous FIFO  |  Step 4 : full peripheral
//   PCLK domain: APB registers, write side of the TX FIFO, read side of the RX FIFO
//   clk_b domain: b_worker (TX FIFO -> transform -> RX FIFO)
//
//  offset name        access  description
//  0x00   TXDATA      WO      write pushes [15:0] into the TX FIFO (dropped + TX_OVF if full); reads 0
//  0x04   RXDATA      RO      read pops the RX FIFO: [15:0] data, [31] VALID (0 = was empty -> RX_UNF)
//  0x08   STATUS      RO      [4:0] TX_LEVEL [12:8] RX_LEVEL [16] TX_FULL [17] TX_EMPTY [18] RX_FULL
//                             [19] RX_EMPTY [20] TX_OVF (sticky) [21] RX_UNF (sticky)
//  0x0C   CTRL        RW      [0] B_EN [2:1] OP [15:8] PACE   (quasi-static: crosses to clk_b via 2-FF)
//  0x10   THRESH      RW      [4:0] TX_LOW [12:8] RX_HIGH   (reset 0x0C04)
//  0x14   INT_ENABLE  RW      [0] RX_AVAIL [1] TX_LOW [2] RX_HIGH [3] ERR
//  0x18   INT_STATUS  RO/W1C  [0] RX not empty [1] TX_LEVEL <= TX_LOW [2] RX_LEVEL >= RX_HIGH (levels)
//                             [3] ERR = TX_OVF | RX_UNF; writing 1 to bit 3 clears both sticky flags
//  0x1C   ID          RO      0x46494631 ("FIF1")
//  other  -           -       PSLVERR; writes to RXDATA, STATUS, ID are PSLVERR
// ============================================================================
module apb_fifo #(
    parameter AW = 4                      // FIFO depth 2**AW (16)
) (
    input  wire        PCLK,
    input  wire        PRESETn,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire        PWRITE,
    input  wire [11:0] PADDR,
    input  wire [31:0] PWDATA,
    input  wire [3:0]  PSTRB,
    input  wire [2:0]  PPROT,
    output reg  [31:0] PRDATA,
    output wire        PREADY,
    output wire        PSLVERR,
    output wire        irq,
    input  wire        clk_b,             // second clock domain
    input  wire        rst_b_n,           // reset synchronized to clk_b
    output wire [15:0] b_moved            // debug: words moved by the worker
);
    localparam [4:0] DEPTH = 5'd1 << AW;
    assign PREADY = 1'b1;
    wire [2:0] idx    = PADDR[4:2];
    wire       mapped = (PADDR[11:5] == 0) && (PADDR[1:0] == 2'b00);
    wire       ro     = (idx == 3'd1) || (idx == 3'd2) || (idx == 3'd7);
    wire       access = PSEL && PENABLE;
    wire       err    = !mapped || (PWRITE && ro);
    assign PSLVERR    = access && err;
    wire       wr     = access && PWRITE && !err;
    wire       rd     = access && !PWRITE && !err;
    wire [31:0] smask = {{8{PSTRB[3]}}, {8{PSTRB[2]}}, {8{PSTRB[1]}}, {8{PSTRB[0]}}};

    reg  [15:0] r_ctrl;   reg [12:0] r_thresh;   reg [3:0] r_ien;   reg tx_ovf, rx_unf;
    reg  [31:0] old_val;
    always @(*) case (idx)
        3'd3: old_val = {16'd0, r_ctrl};  3'd4: old_val = {19'd0, r_thresh};  3'd5: old_val = {28'd0, r_ien};
        default: old_val = 32'd0;
    endcase
    wire [31:0] nv = (old_val & ~smask) | (PWDATA & smask);

    // ---------------- the two FIFOs ----------------
    wire        tx_full, tx_empty_b, rx_full_b, rx_empty;
    wire [AW:0] tx_level, tx_level_b, rx_level, rx_level_b;
    wire [15:0] tx_data_b, rx_data, rx_data_b;
    wire        tx_pop_b, rx_push_b;
    // Push on a TXDATA write (0x00) only if there is room; pop on an RXDATA read (0x04) only if
    // there is data. A read of TXDATA or a write elsewhere never pushes.
    wire tx_wr = wr && (idx == 3'd0);
    wire rx_rd = rd && (idx == 3'd1);
    wire push  = tx_wr && !tx_full;
    wire pop   = rx_rd && !rx_empty;
    async_fifo #(.W(16), .AW(AW)) u_tx (.wclk(PCLK), .wrst_n(PRESETn), .winc(push), .wdata(PWDATA[15:0]), .wfull(tx_full), .wlevel(tx_level),
        .rclk(clk_b), .rrst_n(rst_b_n), .rinc(tx_pop_b), .rdata(tx_data_b), .rempty(tx_empty_b), .rlevel(tx_level_b));
    async_fifo #(.W(16), .AW(AW)) u_rx (.wclk(clk_b), .wrst_n(rst_b_n), .winc(rx_push_b), .wdata(rx_data_b), .wfull(rx_full_b), .wlevel(rx_level_b),
        .rclk(PCLK), .rrst_n(PRESETn), .rinc(pop), .rdata(rx_data), .rempty(rx_empty), .rlevel(rx_level));

    // ---------------- clock domain B ----------------
    wire [10:0] ctrl_b;                   // {PACE, OP, B_EN} in clk_b (quasi-static configuration)
    cdc_sync #(.N(11)) u_ctrl_sync (.clk(clk_b), .rst_n(rst_b_n), .d({r_ctrl[15:8], r_ctrl[2:0]}), .q(ctrl_b));
    b_worker u_wrk (.clk(clk_b), .rst_n(rst_b_n), .en(ctrl_b[0]), .op(ctrl_b[2:1]), .pace(ctrl_b[10:3]),
        .tx_empty(tx_empty_b), .tx_data(tx_data_b), .tx_pop(tx_pop_b),
        .rx_full(rx_full_b), .rx_push(rx_push_b), .rx_data(rx_data_b), .moved(b_moved));

    // ---------------- registers (PCLK) ----------------
    wire [4:0] txl = tx_level, rxl = rx_level;      // levels as 5-bit register fields (AW <= 4)
    wire tx_low  = (txl <= r_thresh[4:0]);
    wire rx_high = (rxl >= r_thresh[12:8]);
    wire [3:0] int_status = {tx_ovf | rx_unf, rx_high, tx_low, !rx_empty};
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            r_ctrl <= 16'h0001;  r_thresh <= 13'h0C04;  r_ien <= 4'd0;  tx_ovf <= 1'b0;  rx_unf <= 1'b0;
        end else begin
            // RW registers, written with the byte-strobe merged value nv (reserved bits stay 0).
            if (wr && idx == 3'd3) r_ctrl   <= {nv[15:8], 5'd0, nv[2:0]};
            if (wr && idx == 3'd4) r_thresh <= {nv[12:8], 3'd0, nv[4:0]};
            if (wr && idx == 3'd5) r_ien    <= nv[3:0];
            // Sticky error flags: W1C on INT_STATUS[3] clears both, then a new error sets
            // its flag in the same clock (set wins over clear).
            if (wr && idx == 3'd6 && nv[3]) begin
                tx_ovf <= 1'b0;
                rx_unf <= 1'b0;
            end
            if (tx_wr && tx_full)  tx_ovf <= 1'b1;   // push while full: word dropped
            if (rx_rd && rx_empty) rx_unf <= 1'b1;   // pop while empty: VALID = 0
        end
    end
    always @(*) begin
        PRDATA = 32'd0;
        if (rd) case (idx)
            3'd1: PRDATA = {!rx_empty, 15'd0, rx_empty ? 16'd0 : rx_data};
            3'd2: PRDATA = {10'd0, rx_unf, tx_ovf, rx_empty, rxl == DEPTH, txl == 5'd0, tx_full, 3'd0, rxl, 3'd0, txl};
            3'd3: PRDATA = {16'd0, r_ctrl};
            3'd4: PRDATA = {19'd0, r_thresh};
            3'd5: PRDATA = {28'd0, r_ien};
            3'd6: PRDATA = {28'd0, int_status};
            3'd7: PRDATA = 32'h4649_4631;
            default: PRDATA = 32'd0;
        endcase
    end
    assign irq = |(int_status & r_ien);
    wire unused = &{1'b0, PPROT, PWDATA[31:16], tx_level_b, rx_level_b, nv[31:16], nv[7:5], nv[3]};
endmodule
