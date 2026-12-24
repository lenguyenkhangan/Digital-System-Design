// ============================================================================
// fifo_system.v  -  Board-independent system: program sequencer -> APB master -> apb_fifo
// T7 asynchronous FIFO  |  Step 6 : system
//   clk   : APB / program domain (50 MHz board clock)
//   clk_b : second clock domain (DE10-Lite ADC_CLK_10 = 10 MHz, DE2-115 CLOCK2_50)
//   rst_n_async : push-button reset; it is synchronized separately into each domain
// ============================================================================
module fifo_system #(
    parameter [31:0] POP_WAIT = 32'd10_000_000
) (
    input  wire        clk,
    input  wire        clk_b,
    input  wire        rst_n_async,
    input  wire        b_pause,           // switch: 1 = stop the worker in domain B
    input  wire [1:0]  b_op,              // switches: transformation
    input  wire [5:0]  b_pace,            // switches: worker pause = b_pace * 4 B clocks
    output wire [15:0] rx_word,           // last word read from the RX FIFO
    output wire [15:0] rx_count,          // words read so far
    output wire [4:0]  tx_level,
    output wire [4:0]  rx_level,
    output wire        irq,
    output wire        bus_err
);
    wire rst_n, rst_b_n;
    rst_sync u_rst_a (.clk(clk),   .rst_n_in(rst_n_async), .rst_n_out(rst_n));
    rst_sync u_rst_b (.clk(clk_b), .rst_n_in(rst_n_async), .rst_n_out(rst_b_n));
    wire        cmd_valid, cmd_ready, cmd_write, rsp_valid, rsp_err;
    wire [11:0] cmd_addr;  wire [31:0] cmd_wdata, rsp_rdata;  wire [3:0] cmd_strb;
    wire        PSEL, PENABLE, PWRITE, PREADY, PSLVERR;  wire [11:0] PADDR;
    wire [31:0] PWDATA, PRDATA;  wire [3:0] PSTRB;  wire [2:0] PPROT;
    wire [7:0]  pc;  wire [91:0] instr;  wire [255:0] slots;  wire [15:0] b_moved;
    wire [31:0] ext_in = {16'd0, b_pace, 2'b00, 5'd0, b_op, !b_pause};
    fifo_demo_rom #(.POP_WAIT(POP_WAIT)) u_rom (.pc(pc), .instr(instr));
    apb_prog_seq u_seq (.clk(clk), .rst_n(rst_n), .pc(pc), .instr(instr), .ext_in(ext_in),
        .cmd_valid(cmd_valid), .cmd_write(cmd_write), .cmd_addr(cmd_addr), .cmd_wdata(cmd_wdata), .cmd_strb(cmd_strb),
        .rsp_valid(rsp_valid), .rsp_rdata(rsp_rdata), .rsp_err(rsp_err), .slots(slots), .bus_err(bus_err));
    apb_master u_mst (.clk(clk), .rst_n(rst_n), .cmd_valid(cmd_valid), .cmd_ready(cmd_ready), .cmd_write(cmd_write),
        .cmd_addr(cmd_addr), .cmd_wdata(cmd_wdata), .cmd_strb(cmd_strb), .rsp_valid(rsp_valid), .rsp_rdata(rsp_rdata), .rsp_err(rsp_err),
        .PSEL(PSEL), .PENABLE(PENABLE), .PWRITE(PWRITE), .PADDR(PADDR), .PWDATA(PWDATA), .PSTRB(PSTRB), .PPROT(PPROT),
        .PRDATA(PRDATA), .PREADY(PREADY), .PSLVERR(PSLVERR));
    apb_fifo u_fifo (.PCLK(clk), .PRESETn(rst_n), .PSEL(PSEL), .PENABLE(PENABLE), .PWRITE(PWRITE), .PADDR(PADDR), .PWDATA(PWDATA),
        .PSTRB(PSTRB), .PPROT(PPROT), .PRDATA(PRDATA), .PREADY(PREADY), .PSLVERR(PSLVERR), .irq(irq),
        .clk_b(clk_b), .rst_b_n(rst_b_n), .b_moved(b_moved));
    assign rx_word  = slots[64 +: 16];
    assign rx_count = slots[96 +: 16];
    assign tx_level = slots[32 +: 5];
    assign rx_level = slots[40 +: 5];
    wire unused = &{1'b0, cmd_ready, b_moved, slots[255:112], slots[95:80], slots[63:45], slots[39:37], slots[31:0]};
endmodule
