// ============================================================================
// de10_lite_top.v  -  T7 asynchronous FIFO demo on Terasic DE10-Lite
//   clock A = MAX10_CLK1_50 (APB, program), clock B = ADC_CLK_10 (10 MHz, worker)
//   SW[1:0] = OP (0 pass, 1 +1, 2 invert, 3 swap)   SW[7:2] = PACE (x4 B clocks)   SW9 = pause the worker
//   HEX3..HEX0 = last word read from the RX FIFO, HEX5..HEX4 = words received (low byte)
//   LEDR[4:0] = TX level, LEDR[9:5] = RX level (as seen by the APB side); HEX5 dot = bus error
//   KEY0 = reset
// ============================================================================
module de10_lite_top (
    input  wire        MAX10_CLK1_50,
    input  wire        ADC_CLK_10,
    input  wire [1:0]  KEY,
    input  wire [9:0]  SW,
    output wire [9:0]  LEDR,
    output wire [7:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    wire [15:0] word, cnt;  wire [4:0] txl, rxl;  wire irq, bus_err;
    // the switches are asynchronous: synchronize them into clock A (the program reads them)
    wire [9:0] sw_s;
    sync_2ff #(.N(10)) u_sw (.clk(MAX10_CLK1_50), .rst_n(1'b1), .d_async(SW), .q_sync(sw_s));
    fifo_system u_sys (.clk(MAX10_CLK1_50), .clk_b(ADC_CLK_10), .rst_n_async(KEY[0]), .b_pause(sw_s[9]), .b_op(sw_s[1:0]),
        .b_pace(sw_s[7:2]), .rx_word(word), .rx_count(cnt), .tx_level(txl), .rx_level(rxl), .irq(irq), .bus_err(bus_err));
    assign LEDR = {rxl, txl};
    hex7seg h0 (.hex(word[3:0]),   .blank(1'b0), .seg(HEX0[6:0]));
    hex7seg h1 (.hex(word[7:4]),   .blank(1'b0), .seg(HEX1[6:0]));
    hex7seg h2 (.hex(word[11:8]),  .blank(1'b0), .seg(HEX2[6:0]));
    hex7seg h3 (.hex(word[15:12]), .blank(1'b0), .seg(HEX3[6:0]));
    hex7seg h4 (.hex(cnt[3:0]),    .blank(1'b0), .seg(HEX4[6:0]));
    hex7seg h5 (.hex(cnt[7:4]),    .blank(1'b0), .seg(HEX5[6:0]));
    assign {HEX5[7], HEX4[7], HEX3[7], HEX2[7], HEX1[7], HEX0[7]} = {~bus_err, 5'b11111};
    wire unused = &{1'b0, KEY[1], sw_s[8], cnt[15:8], irq};
endmodule
