// ============================================================================
// de2_top.v  -  T7 asynchronous FIFO demo on Terasic DE2 (Cyclone II EP2C35F672C6)
//   Port of board/de2_115/de2_115_top.v (same switches, LEDs and displays).
//   clock A = CLOCK_50 (APB, program), clock B = CLOCK_27 (separate 27 MHz oscillator,
//   unrelated to CLOCK_50 -> two really different clock frequencies for the CDC demo)
//   SW[1:0] = OP (0 pass, 1 +1, 2 invert, 3 swap)   SW[7:2] = PACE (x4 B clocks)   SW17 = pause the worker
//   HEX3..HEX0 = last word read from the RX FIFO, HEX7..HEX4 = words received
//   LEDR[4:0] = TX level, LEDR[12:8] = RX level; LEDG0 = bus error, LEDG8 = interrupt
//   KEY0 = reset
// ============================================================================
module de2_top (
    input  wire        CLOCK_50,
    input  wire        CLOCK_27,
    input  wire [3:0]  KEY,
    input  wire [17:0] SW,
    output wire [17:0] LEDR,
    output wire [8:0]  LEDG,
    output wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7,
    output wire        TD_RESET           // DE2: CLOCK_27 comes from the TV-decoder oscillator,
);                                        //      it runs only while TD_RESET = 1
    assign TD_RESET = 1'b1;
    wire [15:0] word, cnt;  wire [4:0] txl, rxl;  wire irq, bus_err;
    wire [17:0] sw_s;
    sync_2ff #(.N(18)) u_sw (.clk(CLOCK_50), .rst_n(1'b1), .d_async(SW), .q_sync(sw_s));
    fifo_system u_sys (.clk(CLOCK_50), .clk_b(CLOCK_27), .rst_n_async(KEY[0]), .b_pause(sw_s[17]), .b_op(sw_s[1:0]),
        .b_pace(sw_s[7:2]), .rx_word(word), .rx_count(cnt), .tx_level(txl), .rx_level(rxl), .irq(irq), .bus_err(bus_err));
    assign LEDR = {5'd0, rxl, 3'd0, txl};
    // board check: heartbeats of the two clocks (LEDG7 = CLOCK_27 / domain B, LEDG6 = CLOCK_50 / domain A)
    reg [24:0] hb_a = 25'd0, hb_b = 25'd0;
    always @(posedge CLOCK_50) hb_a <= hb_a + 1'b1;     // ~1.5 Hz blink on LEDG6
    always @(posedge CLOCK_27) hb_b <= hb_b + 1'b1;     // ~0.8 Hz blink on LEDG7
    assign LEDG = {irq, hb_b[24], hb_a[24], 5'd0, bus_err};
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
