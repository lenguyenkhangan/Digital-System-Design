// common signals and DUT for the T7 APB testbenches (PCLK 20 ns, clk_b CLKB_HALF*2 ns)
reg PCLK = 1'b0;  always #10 PCLK = ~PCLK;
reg clk_b = 1'b0;  real b_half = 16.5;  always #(b_half) clk_b = ~clk_b;
reg PRESETn = 1'b0, rst_b_n = 1'b0;
reg PSEL = 0, PENABLE = 0, PWRITE = 0;
reg [11:0] PADDR = 0;  reg [31:0] PWDATA = 0;  reg [3:0] PSTRB = 0;
wire [31:0] PRDATA;  wire PREADY, PSLVERR, irq;  wire [15:0] b_moved;
apb_fifo dut (.PCLK(PCLK), .PRESETn(PRESETn), .PSEL(PSEL), .PENABLE(PENABLE), .PWRITE(PWRITE), .PADDR(PADDR), .PWDATA(PWDATA),
    .PSTRB(PSTRB), .PPROT(3'b000), .PRDATA(PRDATA), .PREADY(PREADY), .PSLVERR(PSLVERR), .irq(irq),
    .clk_b(clk_b), .rst_b_n(rst_b_n), .b_moved(b_moved));
// the rules of apb_sva.sv, written for Icarus
apb_checks u_chk (.PCLK(PCLK), .PRESETn(PRESETn), .PSEL(PSEL), .PENABLE(PENABLE), .PWRITE(PWRITE), .PREADY(PREADY),
    .PSLVERR(PSLVERR), .PADDR(PADDR), .PWDATA(PWDATA), .PRDATA(PRDATA), .PSTRB(PSTRB));
`ifdef SVA
apb_sva u_apb_sva (.PCLK(PCLK), .PRESETn(PRESETn), .PSEL(PSEL), .PENABLE(PENABLE), .PWRITE(PWRITE), .PREADY(PREADY),
    .PSLVERR(PSLVERR), .PADDR(PADDR), .PWDATA(PWDATA), .PRDATA(PRDATA), .PSTRB(PSTRB));
`endif
localparam [11:0] TXDATA = 12'h00, RXDATA = 12'h04, STATUS = 12'h08, CTRL = 12'h0C, THRESH = 12'h10,
                  INT_EN = 12'h14, INT_STAT = 12'h18, ID_REG = 12'h1C;
function [15:0] f_op(input [1:0] op, input [15:0] x);
    case (op) 2'd0: f_op = x; 2'd1: f_op = x + 16'd1; 2'd2: f_op = ~x; default: f_op = {x[7:0], x[15:8]}; endcase
endfunction
