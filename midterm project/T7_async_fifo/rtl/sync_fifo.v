// ============================================================================
// sync_fifo.v  -  Synchronous (single-clock) FIFO with occupancy counter and
//                 full / empty / almost-full / almost-empty flags
// T7 extension (project requirement: "a synchronous FIFO and an asynchronous FIFO")
//
//   W, AW         : data width, address bits (DEPTH = 2**AW, AW >= 1)
//   AF_LEVEL      : almost_full  = 1 when count >= AF_LEVEL
//   AE_LEVEL      : almost_empty = 1 when count <= AE_LEVEL
//   push : winc && !full      (a write while full is dropped, ovf pulses for one clock)
//   pop  : rinc && !empty     (a read while empty does nothing, unf pulses for one clock)
//   rdata: oldest entry while empty = 0 (show-ahead / first-word-fall-through), so a
//          pop takes the word that is on rdata in that clock.
//   A push and a pop in the same clock are both accepted when the FIFO is neither full
//   nor empty (count unchanged). When full only the pop is accepted (the slot is freed
//   only at the clock edge); when empty only the push is accepted.
//
//   Compared with async_fifo: one clock, so the pointers need no Gray code and no
//   synchronizer, and the flags are exact (not pessimistic) and change in the clock
//   right after the push / pop.
// ============================================================================
module sync_fifo #(
    parameter W        = 16,
    parameter AW       = 4,
    parameter AF_LEVEL = (1 << AW) - 2,   // default: almost full with 2 free slots left
    parameter AE_LEVEL = 2                // default: almost empty with 2 or fewer words
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire          winc,
    input  wire [W-1:0]  wdata,
    input  wire          rinc,
    output wire [W-1:0]  rdata,
    output reg  [AW:0]   count,           // occupancy, 0 .. DEPTH
    output wire          full,
    output wire          empty,
    output wire          almost_full,
    output wire          almost_empty,
    output wire          ovf,             // write while full (this clock)
    output wire          unf              // read while empty (this clock)
);
    localparam [AW:0] DEPTH = {1'b1, {AW{1'b0}}};

    reg  [AW-1:0] wptr, rptr;             // address pointers, wrap naturally at DEPTH
    wire          push = winc && !full;
    wire          pop  = rinc && !empty;

    fifo_mem #(.W(W), .AW(AW)) u_mem (.wclk(clk), .we(push), .waddr(wptr), .wdata(wdata),
                                      .raddr(rptr), .rdata(rdata));

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wptr  <= {AW{1'b0}};
            rptr  <= {AW{1'b0}};
            count <= {(AW+1){1'b0}};
        end else begin
            if (push) wptr <= wptr + 1'b1;
            if (pop)  rptr <= rptr + 1'b1;
            case ({push, pop})
                2'b10:   count <= count + 1'b1;
                2'b01:   count <= count - 1'b1;
                default: count <= count;      // none, or push and pop together
            endcase
        end
    end

    // flags decoded from the registered counter (same clock domain: exact, no delay)
    assign full         = (count == DEPTH);
    assign empty        = (count == {(AW+1){1'b0}});
    assign almost_full  = (count >= AF_LEVEL);
    assign almost_empty = (count <= AE_LEVEL);
    assign ovf          = winc && full;
    assign unf          = rinc && empty;
endmodule
