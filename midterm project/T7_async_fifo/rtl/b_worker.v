// ============================================================================
// b_worker.v  -  The "consumer/producer" in clock domain B: takes one word from the
//                TX FIFO, transforms it and pushes the result into the RX FIFO
// T7 asynchronous FIFO  |  Step 4 : full peripheral
//   op 0 = pass, 1 = +1, 2 = invert, 3 = swap bytes
//   pace = clocks to wait after each word (0 = one word per clock)
//   A word moves only when TX is not empty AND RX is not full (flow control).
// ============================================================================
module b_worker (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        en,
    input  wire [1:0]  op,
    input  wire [7:0]  pace,
    input  wire        tx_empty,
    input  wire [15:0] tx_data,
    output wire        tx_pop,
    input  wire        rx_full,
    output wire        rx_push,
    output reg  [15:0] rx_data,
    output reg  [15:0] moved              // words moved since reset (debug / SignalTap)
);
    reg  [7:0] wait_cnt;
    // Move a word only when enabled, the pace wait is over, TX has a word AND RX has room
    // (pop and push happen in the same clock, so a word is never lost or duplicated).
    wire go = en && (wait_cnt == 8'd0) && !tx_empty && !rx_full;
    assign tx_pop  = go;
    assign rx_push = go;
    always @(*) begin
        case (op)
            2'd0:    rx_data = tx_data;
            2'd1:    rx_data = tx_data + 16'd1;
            2'd2:    rx_data = ~tx_data;
            default: rx_data = {tx_data[7:0], tx_data[15:8]};
        endcase
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wait_cnt <= 8'd0;  moved <= 16'd0;
        end else if (go) begin
            wait_cnt <= pace;  moved <= moved + 16'd1;
        end else if (wait_cnt != 8'd0) begin
            wait_cnt <= wait_cnt - 8'd1;
        end
    end
endmodule
