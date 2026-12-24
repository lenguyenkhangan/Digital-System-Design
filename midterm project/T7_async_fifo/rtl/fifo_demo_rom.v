// ============================================================================
// fifo_demo_rom.v  -  The demo "driver program" for apb_prog_seq (T7)
//   loop: copy the switches to CTRL (B_EN, OP, PACE); read STATUS (-> LEDs);
//         if TX is not full push the next number; if RX is not empty pop one result,
//         count it and wait POP_WAIT clocks (so a human can follow the display)
//   slot0 = next number to send, slot1 = STATUS, slot2 = last RX word, slot3 = words received
// ============================================================================
module fifo_demo_rom #(
    parameter [31:0] POP_WAIT = 32'd10_000_000     // 0.2 s at 50 MHz
) (
    input  wire [7:0]  pc,
    output reg  [91:0] instr
);
    function [91:0] I; input [3:0] op; input [3:0] sl; input [11:0] a; input [31:0] d; input [31:0] m;
        I = {op, sl, a, d, m, 8'h00}; endfunction
    localparam WRIN = 4'd2, WRSLOT = 4'd3, RD = 4'd4, WAIT = 4'd6, JMP = 4'd7, ADDI = 4'd9, BZ = 4'd12;
    localparam TXDATA = 12'h00, RXDATA = 12'h04, STATUS = 12'h08, CTRL = 12'h0C;
    always @(*) begin
        case (pc)
            8'd0:  instr = I(WRIN,   0, CTRL,   32'h0, 32'h0000_FF07);  // CTRL = {PACE, OP, B_EN} from the switches
            8'd1:  instr = I(RD,     1, STATUS, 0, 0);
            8'd2:  instr = I(BZ,     1, 12'h0,  32'd4, 32'h0001_0000);  // TX_FULL = 0 -> push
            8'd3:  instr = I(JMP,    0, 12'h0,  32'd6, 0);
            8'd4:  instr = I(WRSLOT, 0, TXDATA, 0, 0);                  // TXDATA = slot0
            8'd5:  instr = I(ADDI,   0, 12'h0,  32'd1, 0);
            8'd6:  instr = I(BZ,     1, 12'h0,  32'd8, 32'h0008_0000);  // RX_EMPTY = 0 -> pop
            8'd7:  instr = I(JMP,    0, 12'h0,  32'd0, 0);
            8'd8:  instr = I(RD,     2, RXDATA, 0, 0);
            8'd9:  instr = I(ADDI,   3, 12'h0,  32'd1, 0);
            8'd10: instr = I(WAIT,   0, 12'h0,  POP_WAIT, 0);
            8'd11: instr = I(JMP,    0, 12'h0,  32'd0, 0);
            default: instr = 92'd0;
        endcase
    end
endmodule
