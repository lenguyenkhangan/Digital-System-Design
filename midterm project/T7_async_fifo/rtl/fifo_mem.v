// ============================================================================
// fifo_mem.v  -  Dual-port FIFO storage: write port in the write clock domain,
//                asynchronous read port (address from the read domain)
// T7 asynchronous FIFO  |  Step 3 : building block (given)
//   16 x 16 bits are built from LUT-RAM / registers on both FPGAs. The read data
//   are valid because the read side only reads entries the write side finished
//   several clocks ago (the pointer crossing takes 2 read clocks).
// ============================================================================
module fifo_mem #(
    parameter W  = 16,
    parameter AW = 4
) (
    input  wire          wclk,
    input  wire          we,
    input  wire [AW-1:0] waddr,
    input  wire [W-1:0]  wdata,
    input  wire [AW-1:0] raddr,
    output wire [W-1:0]  rdata
);
    reg [W-1:0] mem [0:(1<<AW)-1];
    always @(posedge wclk) if (we) mem[waddr] <= wdata;
    assign rdata = mem[raddr];
endmodule
