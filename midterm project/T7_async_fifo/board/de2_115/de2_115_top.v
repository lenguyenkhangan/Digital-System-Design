// ============================================================================
// de2_115_top.v  -  T7 asynchronous FIFO demo on Terasic DE2-115
//   clock A = CLOCK_50 (APB, program), clock B = CLOCK2_50 (separate pin; treated as unrelated)
//   SW[1:0] = OP (0 pass, 1 +1, 2 invert, 3 swap)   SW[7:2] = PACE (x4 B clocks)   SW17 = pause the worker
//   HEX3..HEX0 = last word read from the RX FIFO, HEX7..HEX4 = words received
//   LEDR[4:0] = TX level, LEDR[12:8] = RX level; LEDG0 = bus error, LEDG8 = interrupt
//   KEY0 = reset
// ============================================================================
module de2_115_top (
    input  wire        CLOCK_50,
    input  wire        CLOCK2_50,
    input  wire [3:0]  KEY,
    input  wire [17:0] SW,
    output wire [17:0] LEDR,
    output wire [8:0]  LEDG,
    output wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7
);
    wire [15:0] word, cnt;  wire [4:0] txl, rxl;  wire irq, bus_err;
    wire [17:0] sw_s;
    sync_2ff #(.N(18)) u_sw (.clk(CLOCK_50), .rst_n(1'b1), .d_async(SW), .q_sync(sw_s));
    fifo_system u_sys (.clk(CLOCK_50), .clk_b(CLOCK2_50), .rst_n_async(KEY[0]), .b_pause(sw_s[17]), .b_op(sw_s[1:0]),
        .b_pace(sw_s[7:2]), .rx_word(word), .rx_count(cnt), .tx_level(txl), .rx_level(rxl), .irq(irq), .bus_err(bus_err));
    assign LEDR = {5'd0, rxl, 3'd0, txl};
    assign LEDG = {irq, 7'd0, bus_err};
    hex7seg h0 (.hex(word[3:0]),   .blank(1'b0), .seg(HEX0));
    hex7seg h1 (.hex(word[7:4]),   .blank(1'b0), .seg(HEX1));
    hex7seg h2 (.hex(word[11:8]),  .blank(1'b0), .seg(HEX2));
    hex7seg h3 (.hex(word[15:12]), .blank(1'b0), .seg(HEX3));
    hex7seg h4 (.hex(cnt[3:0]),    .blank(1'b0), .seg(HEX4));
    hex7seg h5 (.hex(cnt[7:4]),    .blank(1'b0), .seg(HEX5));
    hex7seg h6 (.hex(cnt[11:8]),   .blank(1'b0), .seg(HEX6));
    hex7seg h7 (.hex(cnt[15:12]),  .blank(1'b0), .seg(HEX7));
    wire unused = &{1'b0, KEY[3:1], sw_s[16:8]};
endmodule
