// ============================================================================
// gray2bin.v  -  Gray code to binary converter (combinational)
// T7 asynchronous FIFO  |  Step 1 : basic circuit
//   b[N-1] = g[N-1];  b[i] = b[i+1] xor g[i]   (each binary bit is the xor of all
//   Gray bits above and including it)
// ============================================================================
module gray2bin #(
    parameter N = 5
) (
    input  wire [N-1:0] g,
    output reg  [N-1:0] b
);
    integer i;
    always @(*) begin
        // Convert from the MSB down: b[N-1] = g[N-1], then b[i] = b[i+1] ^ g[i].
        b[N-1] = g[N-1];
        for (i = N-2; i >= 0; i = i - 1)
            b[i] = b[i+1] ^ g[i];
    end
endmodule
