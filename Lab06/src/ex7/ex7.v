// ex7.v - Lab Exercise 7 (dp_rtype + mini FSM) on Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE
//   Top-level entity = ex7
//   Controls:
//     KEY[0]  = reset (active low)
//     KEY[1]  = step clock (1 press = 1 cycle, active low; 8 instructions = 32 presses)
//     SW[9:8] = Display select: 00 PC, 01 IR, 10 ALUOut, 11 R[SW[4:0]]
//     SW[4:0] = Register address to inspect when SW[9:8] = 11
//   Outputs:
//     HEX7..HEX0 = selected 32-bit value
//     LEDR[3:0]  = FSM state (0=S0, 1=S1, 6=S6, 7=S7, 9=S9, A=S10)

// ---------------------------------------------------------------- top level
module ex7 (input         CLOCK_50,
            input  [3:0]  KEY,
            input  [17:0] SW,
            output [17:0] LEDR,
            output [8:0]  LEDG,
            output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire        rst, step;
  wire        pcen, irwrite, regwrite, alusrca, regdst, zero;
  wire [1:0]  alusrcb, aluop;
  wire [2:0]  alucontrol;
  wire [3:0]  state;
  wire [5:0]  op, funct;
  wire [31:0] adr, readdata, pc, instr, aluout, regval;
  reg  [31:0] disp;

  debounce #(.N(19)) d1 (.clk(CLOCK_50), .btn(~KEY[0]), .q(rst));
  debounce #(.N(19)) d2 (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  ctrl_rtype ctrl (.clk(step), .reset(rst), .op(op),
                   .pcen(pcen), .irwrite(irwrite), .regwrite(regwrite),
                   .alusrca(alusrca), .regdst(regdst),
                   .alusrcb(alusrcb), .aluop(aluop), .state(state));

  aludec ad (.funct(funct), .aluop(aluop), .alucontrol(alucontrol));

  dp_rtype dut (.clk(step), .reset(rst),
                .pcen(pcen), .irwrite(irwrite), .regwrite(regwrite),
                .alusrca(alusrca), .regdst(regdst), .alusrcb(alusrcb),
                .alucontrol(alucontrol),
                .op(op), .funct(funct), .zero(zero),
                .adr(adr), .readdata(readdata),
                .dbg_ra(SW[4:0]), .dbg_pc(pc), .dbg_instr(instr),
                .dbg_aluout(aluout), .dbg_rd(regval));

  mem_rtype u_mem (.clk(step), .we(1'b0), .a(adr), .wd(32'b0), .rd(readdata));

  always @(*)
    case (SW[9:8])
      2'b00: disp = pc;
      2'b01: disp = instr;
      2'b10: disp = aluout;
      2'b11: disp = regval;
    endcase

  assign LEDR = {14'b0, state};
  assign LEDG = 9'b0;

  hex7seg h0 (.x(disp[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(disp[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(disp[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(disp[15:12]), .seg(HEX3));
  hex7seg h4 (.x(disp[19:16]), .seg(HEX4));
  hex7seg h5 (.x(disp[23:20]), .seg(HEX5));
  hex7seg h6 (.x(disp[27:24]), .seg(HEX6));
  hex7seg h7 (.x(disp[31:28]), .seg(HEX7));
endmodule

// ---------------------------------------------------------------- mini FSM (R-type & addi)
module ctrl_rtype (input            clk, reset,
                   input      [5:0] op,
                   output reg       pcen, irwrite, regwrite, alusrca, regdst,
                   output reg [1:0] alusrcb, aluop,
                   output reg [3:0] state);
  parameter S0 = 4'd0, S1 = 4'd1, S6 = 4'd6, S7 = 4'd7, S9 = 4'd9, S10 = 4'd10;
  parameter OP_RTYPE = 6'b000000, OP_ADDI = 6'b001000;
  reg [3:0] nextstate;

  always @(posedge clk or posedge reset)
    if (reset) state <= S0;
    else       state <= nextstate;

  always @(*)
    case (state)
      S0:  nextstate = S1;
      S1:  nextstate = (op == OP_ADDI) ? S9 : S6;
      S6:  nextstate = S7;
      S7:  nextstate = S0;
      S9:  nextstate = S10;
      S10: nextstate = S0;
      default: nextstate = S0;
    endcase

  always @(*) begin
    pcen = 0; irwrite = 0; regwrite = 0; alusrca = 0; regdst = 0;
    alusrcb = 2'b00; aluop = 2'b00;
    case (state)
      S0:  begin pcen = 1; irwrite = 1; alusrcb = 2'b01; end
      S1:  begin alusrcb = 2'b11; end
      S6:  begin alusrca = 1; aluop = 2'b10; end
      S7:  begin regwrite = 1; regdst = 1; end
      S9:  begin alusrca = 1; alusrcb = 2'b10; end
      S10: begin regwrite = 1; end
      default: ;
    endcase
  end
endmodule

// ---------------------------------------------------------------- dp_rtype (with debug ports)
module dp_rtype (input         clk, reset,
                 input         pcen, irwrite, regwrite,
                 input         alusrca, regdst,
                 input  [1:0]  alusrcb,
                 input  [2:0]  alucontrol,
                 output [5:0]  op, funct,
                 output        zero,
                 output [31:0] adr,
                 input  [31:0] readdata,
                 input  [4:0]  dbg_ra,
                 output [31:0] dbg_pc, dbg_instr, dbg_aluout, dbg_rd);
  wire [4:0]  writereg;
  wire [31:0] pc, instr, a, b, srca, srcb, aluresult, aluout;
  wire [31:0] signimm, signimmsh, rd1, rd2;

  assign op         = instr[31:26];
  assign funct      = instr[5:0];
  assign adr        = pc;
  assign dbg_pc     = pc;
  assign dbg_instr  = instr;
  assign dbg_aluout = aluout;

  flopenr #(32) pcreg    (clk, reset, pcen, aluresult, pc);
  flopenr #(32) instrreg (clk, reset, irwrite, readdata, instr);
  mux2    #(5)  regdstmux(instr[20:16], instr[15:11], regdst, writereg);
  regfile       rf       (clk, regwrite, instr[25:21], instr[20:16],
                          writereg, aluout, rd1, rd2, dbg_ra, dbg_rd);
  signext       se       (instr[15:0], signimm);
  sl2           immsh    (signimm, signimmsh);
  flopr   #(32) areg     (clk, reset, rd1, a);
  flopr   #(32) breg     (clk, reset, rd2, b);
  mux2    #(32) srcamux  (pc, a, alusrca, srca);
  mux4    #(32) srcbmux  (b, 32'd4, signimm, signimmsh, alusrcb, srcb);
  alu           u_alu    (srca, srcb, alucontrol, aluresult, zero);
  flopr   #(32) alureg   (clk, reset, aluresult, aluout);
endmodule

// ---------------------------------------------------------------- building blocks
module mux2 #(parameter WIDTH = 32)
            (input  [WIDTH-1:0] d0, d1,
             input              s,
             output [WIDTH-1:0] y);
  assign y = s ? d1 : d0;
endmodule

module mux4 #(parameter WIDTH = 32)
            (input      [WIDTH-1:0] d0, d1, d2, d3,
             input      [1:0]       s,
             output reg [WIDTH-1:0] y);
  always @(*)
    case (s)
      2'b00: y = d0; 2'b01: y = d1;
      2'b10: y = d2; 2'b11: y = d3;
    endcase
endmodule

module signext (input [15:0] a, output [31:0] y);
  assign y = {{16{a[15]}}, a};
endmodule

module sl2 (input [31:0] a, output [31:0] y);
  assign y = {a[29:0], 2'b00};
endmodule

module flopr #(parameter WIDTH = 32)
             (input clk, reset, input [WIDTH-1:0] d, output reg [WIDTH-1:0] q);
  always @(posedge clk or posedge reset)
    if (reset) q <= 0; else q <= d;
endmodule

module flopenr #(parameter WIDTH = 32)
               (input clk, reset, en, input [WIDTH-1:0] d, output reg [WIDTH-1:0] q);
  always @(posedge clk or posedge reset)
    if (reset) q <= 0; else if (en) q <= d;
endmodule

module regfile (input         clk, we3,
                input  [4:0]  ra1, ra2, wa3,
                input  [31:0] wd3,
                output [31:0] rd1, rd2,
                input  [4:0]  dbg_ra,
                output [31:0] dbg_rd);
  reg [31:0] rf [31:0];
  always @(posedge clk)
    if (we3) rf[wa3] <= wd3;
  assign rd1    = (ra1    != 0) ? rf[ra1]    : 32'b0;
  assign rd2    = (ra2    != 0) ? rf[ra2]    : 32'b0;
  assign dbg_rd = (dbg_ra != 0) ? rf[dbg_ra] : 32'b0;
endmodule

module alu (input      [31:0] a, b,
            input      [2:0]  alucontrol,
            output reg [31:0] result,
            output            zero);
  wire [31:0] bb  = alucontrol[2] ? ~b : b;
  wire [31:0] sum = a + bb + {31'b0, alucontrol[2]};
  wire        ovf = (a[31] ^ b[31]) & (a[31] ^ sum[31]);
  always @(*)
    case (alucontrol[1:0])
      2'b00: result = a & bb;
      2'b01: result = a | bb;
      2'b10: result = sum;
      2'b11: result = {31'b0, sum[31] ^ ovf};
    endcase
  assign zero = (result == 32'b0);
endmodule

module aludec (input [5:0] funct, input [1:0] aluop, output reg [2:0] alucontrol);
  always @(*)
    case (aluop)
      2'b00: alucontrol = 3'b010;
      2'b01: alucontrol = 3'b110;
      default: case (funct)
        6'b100000: alucontrol = 3'b010; // add
        6'b100010: alucontrol = 3'b110; // sub
        6'b100100: alucontrol = 3'b000; // and
        6'b100101: alucontrol = 3'b001; // or
        6'b101010: alucontrol = 3'b111; // slt
        default:   alucontrol = 3'b010;
      endcase
    endcase
endmodule

// ---------------------------------------------------------------- mem (built-in rtype.asm)
module mem_rtype (input clk, we, input [31:0] a, wd, output [31:0] rd);
  reg [31:0] RAM [0:63];
  integer i;
  initial begin
    for (i = 0; i < 64; i = i + 1) RAM[i] = 32'h00000000;
    RAM[0] = 32'h20020005; // addi $2, $0, 5    -> $2 = 5
    RAM[1] = 32'h2003000c; // addi $3, $0, 12   -> $3 = 12
    RAM[2] = 32'h2067fff7; // addi $7, $3, -9   -> $7 = 3
    RAM[3] = 32'h00e22025; // or   $4, $7, $2   -> $4 = 7
    RAM[4] = 32'h00642824; // and  $5, $3, $4   -> $5 = 4
    RAM[5] = 32'h00a42820; // add  $5, $5, $4   -> $5 = 11
    RAM[6] = 32'h0064302a; // slt  $6, $3, $4   -> $6 = 0
    RAM[7] = 32'h00e23822; // sub  $7, $7, $2   -> $7 = -2 (FFFFFFFE)
  end
  assign rd = RAM[a[7:2]];
  always @(posedge clk)
    if (we) RAM[a[7:2]] <= wd;
endmodule

// ---------------------------------------------------------------- hex7seg & debounce
module hex7seg (input [3:0] x, output reg [6:0] seg);
  always @(*)
    case (x)
      4'h0: seg = 7'b1000000;  4'h1: seg = 7'b1111001;
      4'h2: seg = 7'b0100100;  4'h3: seg = 7'b0110000;
      4'h4: seg = 7'b0011001;  4'h5: seg = 7'b0010010;
      4'h6: seg = 7'b0000010;  4'h7: seg = 7'b1111000;
      4'h8: seg = 7'b0000000;  4'h9: seg = 7'b0010000;
      4'hA: seg = 7'b0001000;  4'hB: seg = 7'b0000011;
      4'hC: seg = 7'b1000110;  4'hD: seg = 7'b0100001;
      4'hE: seg = 7'b0000110;  default: seg = 7'b0001110;
    endcase
endmodule

module debounce #(parameter N = 19)
                (input clk, btn, output reg q = 0);
  reg [1:0]   sync = 0;
  reg [N-1:0] cnt  = 0;
  always @(posedge clk) begin
    sync <= {sync[0], btn};
    if (sync[1] == q) cnt <= 0;
    else begin
      cnt <= cnt + 1'b1;
      if (&cnt) q <= sync[1];
    end
  end
endmodule