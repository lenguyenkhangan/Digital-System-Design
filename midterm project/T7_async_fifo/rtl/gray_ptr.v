// ============================================================================
// gray_ptr.v  -  FIFO pointer: binary counter with a registered Gray-code copy
// T7 asynchronous FIFO  |  Step 1 : basic circuit
//   bin  : AW+1 bits (AW address bits + 1 wrap bit), counts the accepted pushes/pops
//   gray : Gray code of bin, registered (only this copy may cross a clock domain)
//   bin_next / gray_next : the values after this clock (used by the full/empty logic)
// ============================================================================
module gray_ptr #(
    parameter AW = 4                      // address bits, DEPTH = 2**AW
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire          inc,             // advance by one this clock
    output reg  [AW:0]   bin,
    output reg  [AW:0]   gray,
    output wire [AW:0]   bin_next,
    output wire [AW:0]   gray_next
);
    // Next binary value (+1 when inc) and its Gray code g = b xor (b >> 1).
    // gray_next is built from bin_next (not bin), so the Gray register is never one count behind.
    assign bin_next  = bin + {{AW{1'b0}}, inc};
    assign gray_next = bin_next ^ (bin_next >> 1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            bin  <= {(AW+1){1'b0}};
            gray <= {(AW+1){1'b0}};
        end else begin
            bin  <= bin_next;
            gray <= gray_next;            // registered: no glitches can reach the other domain
        end
    end
endmodule
