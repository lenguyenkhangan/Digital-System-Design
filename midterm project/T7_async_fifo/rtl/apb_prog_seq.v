// ============================================================================
// apb_prog_seq.v  -  Tiny "program sequencer": plays the role of a CPU running a
//                    driver program, one APB operation per instruction
// shared building block for the board demos (T3 - T6)
//   instruction (from a ROM module given as the program):
//     [91:88] op   [87:84] slot   [83:72] addr   [71:40] data   [39:8] mask   [7:0] unused
//   op  1 WR      write  data                        to addr
//   op  2 WRIN    write  (ext_in & mask) | data       to addr      (e.g. switches)
//   op  3 WRSLOT  write  slot[s]                     to addr
//   op  4 RD      read addr -> slot[s]
//   op  5 POLL    read addr until (rdata & mask) == data
//   op  6 WAIT    wait data clocks
//   op  7 JMP     pc <= data[7:0]
//   op  8 RDACC   read addr -> slot[s] = {slot[s][23:0], rdata[7:0]}  (assemble bytes)
//   op  9 ADDI    slot[s] = slot[s] + data            (no bus access)
//   op 10 ANDI    slot[s] = slot[s] & data            (no bus access)
//   op 11 RDSH4   read addr -> slot[s] = {slot[s][27:0], rdata[3:0]}  (shift in a hex digit)
//   op 12 BZ      if ((slot[s] & mask) == 0) pc <= data[7:0]  else pc + 1   (no bus access)
// ============================================================================
module apb_prog_seq (
    input  wire         clk,
    input  wire         rst_n,
    output reg  [7:0]   pc,
    input  wire [91:0]  instr,           // instruction at pc (combinational ROM)
    input  wire [31:0]  ext_in,
    output reg          cmd_valid,
    output reg          cmd_write,
    output reg  [11:0]  cmd_addr,
    output reg  [31:0]  cmd_wdata,
    output wire [3:0]   cmd_strb,
    input  wire         rsp_valid,
    input  wire [31:0]  rsp_rdata,
    input  wire         rsp_err,
    output wire [255:0] slots,           // 8 result registers of 32 bits
    output reg          bus_err
);
    localparam OP_WR = 4'd1, OP_WRIN = 4'd2, OP_WRSLOT = 4'd3, OP_RD = 4'd4, OP_POLL = 4'd5,
               OP_WAIT = 4'd6, OP_JMP = 4'd7, OP_RDACC = 4'd8,
               OP_ADDI = 4'd9, OP_ANDI = 4'd10, OP_RDSH4 = 4'd11, OP_BZ = 4'd12;
    wire [3:0]  op = instr[91:88], sl = instr[87:84];
    wire [11:0] addr = instr[83:72];
    wire [31:0] data = instr[71:40], mask = instr[39:8];
    reg  [31:0] slot [0:7];
    reg         busy;
    reg  [31:0] wcnt;
    assign cmd_strb = 4'hF;
    genvar g;
    generate for (g = 0; g < 8; g = g + 1) begin : g_s assign slots[32*g +: 32] = slot[g]; end endgenerate

    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pc <= 8'd0; cmd_valid <= 1'b0; cmd_write <= 1'b0; cmd_addr <= 12'd0; cmd_wdata <= 32'd0;
            busy <= 1'b0; wcnt <= 32'd0; bus_err <= 1'b0;
            for (i = 0; i < 8; i = i + 1) slot[i] <= 32'd0;
        end else begin
            cmd_valid <= 1'b0;
            if (!busy) begin
                case (op)
                    OP_WR, OP_WRIN, OP_WRSLOT, OP_RD, OP_POLL, OP_RDACC, OP_RDSH4: begin
                        cmd_valid <= 1'b1;  busy <= 1'b1;  cmd_addr <= addr;
                        cmd_write <= (op == OP_WR) || (op == OP_WRIN) || (op == OP_WRSLOT);
                        cmd_wdata <= (op == OP_WRIN) ? ((ext_in & mask) | data) : (op == OP_WRSLOT) ? slot[sl[2:0]] : data;
                    end
                    OP_WAIT: if (wcnt >= data) begin wcnt <= 32'd0; pc <= pc + 8'd1; end else wcnt <= wcnt + 32'd1;
                    OP_JMP : pc <= data[7:0];
                    OP_ADDI: begin slot[sl[2:0]] <= slot[sl[2:0]] + data; pc <= pc + 8'd1; end
                    OP_ANDI: begin slot[sl[2:0]] <= slot[sl[2:0]] & data; pc <= pc + 8'd1; end
                    OP_BZ  : pc <= ((slot[sl[2:0]] & mask) == 32'd0) ? data[7:0] : pc + 8'd1;
                    default: pc <= pc;                          // op 0 = halt
                endcase
            end else if (rsp_valid) begin
                busy <= 1'b0;
                if (rsp_err) bus_err <= 1'b1;
                case (op)
                    OP_RD   : begin slot[sl[2:0]] <= rsp_rdata; pc <= pc + 8'd1; end
                    OP_RDACC: begin slot[sl[2:0]] <= {slot[sl[2:0]][23:0], rsp_rdata[7:0]}; pc <= pc + 8'd1; end
                    OP_RDSH4: begin slot[sl[2:0]] <= {slot[sl[2:0]][27:0], rsp_rdata[3:0]}; pc <= pc + 8'd1; end
                    OP_POLL : if ((rsp_rdata & mask) == data) pc <= pc + 8'd1;     // else read again
                    default : pc <= pc + 8'd1;
                endcase
            end
        end
    end
endmodule
