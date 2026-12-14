// ex12.v - Lab Exercise 12 (Extended Multicycle MIPS with BNE on Terasic DE2)
//   Top-level entity = ex12 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Extension: bne rs, rt, label (opcode = 6'b000101, State S12 = BNEEX)
//   Controls:
//     KEY[0]  = reset (active low)
//     KEY[1]  = step clock (1 press = 1 cycle, active low)
//     SW[9]   = run mode (0: step b?ng KEY[1], 1: t? ch?y ~3 Hz)
//     SW[7:5] = sel: 000 PC, 001 IR, 010 ALUOut, 011 R[addr], 100 Mem[addr*4],
//                    101 cycle counter, 110 Adr, 111 WriteData
//     SW[4:0] = addr (ð?a ch? thanh ghi ho?c word b? nh?; Mem[84] = word 21 = 5'b10101)
//   Outputs:
//     HEX7..HEX0 = giá tr? 32-bit ðý?c ch?n
//     LEDR[3:0]  = tr?ng thái FSM (S0..S12)
//     LEDR[7]    = CPU clock, LEDR[8] = MemWrite, LEDR[9] = done (Mem[84] == 7)

// ---------------------------------------------------------------- top level
module ex12 (input         CLOCK_50,
             input  [3:0]  KEY,
             input  [17:0] SW,
             output [17:0] LEDR,
             output [8:0]  LEDG,
             output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [31:0] value;
  wire [3:0]  state;
  wire        mw, done, cclk;

  cpu_board #(.DIV(23), .DB(19)) board (
    .clk(CLOCK_50),
    .btn_reset(~KEY[0]),
    .btn_step(~KEY[1]),
    .run(SW[9]),
    .sel(SW[7:5]),
    .addr(SW[4:0]),
    .value(value),
    .state(state),
    .memwrite_led(mw),
    .done_led(done),
    .cpu_clk_led(cclk)
  );

  hex7seg h0 (.x(value[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(value[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(value[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(value[15:12]), .seg(HEX3));
  hex7seg h4 (.x(value[19:16]), .seg(HEX4));
  hex7seg h5 (.x(value[23:20]), .seg(HEX5));
  hex7seg h6 (.x(value[27:24]), .seg(HEX6));
  hex7seg h7 (.x(value[31:28]), .seg(HEX7));

  assign LEDR = {8'b0, done, mw, cclk, 3'b0, state};
  assign LEDG = 9'b0;
endmodule

// ---------------------------------------------------------------- cpu_board
module cpu_board #(parameter DIV = 23, parameter DB = 19)
                 (input         clk,
                  input         btn_reset, btn_step,
                  input         run,
                  input  [2:0]  sel,
                  input  [4:0]  addr,
                  output [31:0] value,
                  output [3:0]  state,
                  output        memwrite_led, done_led, cpu_clk_led);
  wire         reset, step, cpu_clk;
  reg  [DIV:0] div = 0;
  wire [31:0]  adr, writedata, readdata, pc, instr, aluout, regval, memval;
  wire         memwrite;
  reg  [31:0]  cycles;
  reg          done;

  debounce #(DB) dbr (.clk(clk), .btn(btn_reset), .q(reset));
  debounce #(DB) dbs (.clk(clk), .btn(btn_step),  .q(step));

  always @(posedge clk) div <= div + 1'b1;
  assign cpu_clk = run ? div[DIV] : step;

  mips_dbg cpu (
    .clk(cpu_clk), .reset(reset),
    .adr(adr), .writedata(writedata), .memwrite(memwrite), .readdata(readdata),
    .dbg_ra(addr), .dbg_pc(pc), .dbg_instr(instr),
    .dbg_aluout(aluout), .dbg_rd(regval), .dbg_state(state)
  );

  mem_dbg memory (
    .clk(cpu_clk), .we(memwrite), .a(adr), .wd(writedata), .rd(readdata),
    .dbg_a({1'b0, addr}), .dbg_rd(memval)
  );

  always @(posedge cpu_clk or posedge reset)
    if (reset) begin
      cycles <= 0;
      done   <= 0;
    end else begin
      cycles <= cycles + 1'b1;
      if (memwrite && adr == 32'd84 && writedata == 32'd7)
        done <= 1'b1;
    end

  reg [31:0] v;
  always @(*)
    case (sel)
      3'd0:    v = pc;
      3'd1:    v = instr;
      3'd2:    v = aluout;
      3'd3:    v = regval;
      3'd4:    v = memval;
      3'd5:    v = cycles;
      3'd6:    v = adr;
      default: v = writedata;
    endcase

  assign value        = v;
  assign memwrite_led = memwrite;
  assign done_led     = done;
  assign cpu_clk_led  = cpu_clk;
endmodule

// ---------------------------------------------------------------- mips_dbg (with BNE)
module mips_dbg (input         clk, reset,
                 output [31:0] adr, writedata,
                 output        memwrite,
                 input  [31:0] readdata,
                 input  [4:0]  dbg_ra,
                 output [31:0] dbg_pc, dbg_instr, dbg_aluout, dbg_rd,
                 output [3:0]  dbg_state);
  wire       zero, pcen, pcwrite, branch, bne, irwrite, regwrite;
  wire       alusrca, iord, memtoreg, regdst;
  wire [1:0] alusrcb, pcsrc, aluop;
  wire [2:0] alucontrol;
  wire [5:0] op, funct;

  maindec md (clk, reset, op, pcwrite, memwrite, irwrite, regwrite,
              alusrca, branch, bne, iord, memtoreg, regdst,
              alusrcb, pcsrc, aluop, dbg_state);
  aludec  ad (funct, aluop, alucontrol);

  // C?p nh?t PC khi Fetch/Jump (pcwrite), BEQ th?a (branch & zero), ho?c BNE th?a (bne & ~zero)
  assign pcen = pcwrite | (branch & zero) | (bne & ~zero);

  datapath_dbg dp (clk, reset, pcen, irwrite, regwrite,
                   alusrca, iord, memtoreg, regdst, alusrcb, pcsrc, alucontrol,
                   op, funct, zero, adr, writedata, readdata,
                   dbg_ra, dbg_pc, dbg_instr, dbg_aluout, dbg_rd);
endmodule

// ---------------------------------------------------------------- maindec (13 states: S0..S12)
module maindec (input            clk, reset,
                input      [5:0] op,
                output           pcwrite, memwrite, irwrite, regwrite,
                output           alusrca, branch, bne, iord, memtoreg, regdst,
                output     [1:0] alusrcb, pcsrc, aluop,
                output reg [3:0] state);
  parameter FETCH   = 4'd0,  DECODE  = 4'd1,  MEMADR  = 4'd2,  MEMRD   = 4'd3,
            MEMWB   = 4'd4,  MEMWR   = 4'd5,  RTYPEEX = 4'd6,  RTYPEWB = 4'd7,
            BEQEX   = 4'd8,  ADDIEX  = 4'd9,  ADDIWB  = 4'd10, JEX     = 4'd11,
            BNEEX   = 4'd12;

  parameter LW    = 6'b100011, SW   = 6'b101011, RTYPE = 6'b000000,
            BEQ   = 6'b000100, ADDI = 6'b001000, J     = 6'b000010,
            BNE   = 6'b000101;

  reg [3:0]  nextstate;
  reg [15:0] controls;

  always @(posedge clk or posedge reset)
    if (reset) state <= FETCH;
    else       state <= nextstate;

  always @(*)
    case (state)
      FETCH:   nextstate = DECODE;
      DECODE:  case (op)
                 LW:      nextstate = MEMADR;
                 SW:      nextstate = MEMADR;
                 RTYPE:   nextstate = RTYPEEX;
                 BEQ:     nextstate = BEQEX;
                 BNE:     nextstate = BEQEX;
                 ADDI:    nextstate = ADDIEX;
                 J:       nextstate = JEX;
                 default: nextstate = FETCH;
               endcase
      MEMADR:  nextstate = (op == LW) ? MEMRD : MEMWR;
      MEMRD:   nextstate = MEMWB;
      MEMWB:   nextstate = FETCH;
      MEMWR:   nextstate = FETCH;
      RTYPEEX: nextstate = RTYPEWB;
      RTYPEWB: nextstate = FETCH;
      BEQEX:   nextstate = FETCH;
      BNEEX:   nextstate = FETCH;
      ADDIEX:  nextstate = ADDIWB;
      ADDIWB:  nextstate = FETCH;
      JEX:     nextstate = FETCH;
      default: nextstate = FETCH;
    endcase

  assign {pcwrite, memwrite, irwrite, regwrite, alusrca, branch, bne, iord,
          memtoreg, regdst, alusrcb, pcsrc, aluop} = controls;

  always @(*)
    case (state)                 // pmirabnimr  bb pp aa
      FETCH:   controls = 16'b1010000000_01_00_00;
      DECODE:  controls = 16'b0000000000_11_00_00;
      MEMADR:  controls = 16'b0000100000_10_00_00;
      MEMRD:   controls = 16'b0000000100_00_00_00;
      MEMWB:   controls = 16'b0001000010_00_00_00;
      MEMWR:   controls = 16'b0100000100_00_00_00;
      RTYPEEX: controls = 16'b0000100000_00_00_10;
      RTYPEWB: controls = 16'b0001000001_00_00_00;
      BEQEX:   controls = 16'b0000110000_00_01_01;
      BNEEX:   controls = 16'b0000101000_00_01_01;
      ADDIEX:  controls = 16'b0000100000_10_00_00;
      ADDIWB:  controls = 16'b0001000000_00_00_00;
      JEX:     controls = 16'b1000000000_00_10_00;
      default: controls = 16'b0000000000_00_00_00;
    endcase
endmodule

// ---------------------------------------------------------------- datapath_dbg
module datapath_dbg (input         clk, reset,
                     input         pcen, irwrite, regwrite,
                     input         alusrca, iord, memtoreg, regdst,
                     input  [1:0]  alusrcb, pcsrc,
                     input  [2:0]  alucontrol,
                     output [5:0]  op, funct,
                     output        zero,
                     output [31:0] adr, writedata,
                     input  [31:0] readdata,
                     input  [4:0]  dbg_ra,
                     output [31:0] dbg_pc, dbg_instr, dbg_aluout, dbg_rd);
  wire [4:0]  writereg;
  wire [31:0] pcnext, pc, instr, data, srca, srcb, a, aluresult, aluout;
  wire [31:0] signimm, signimmsh, wd3, rd1, rd2;

  assign op         = instr[31:26];
  assign funct      = instr[5:0];
  assign dbg_pc     = pc;
  assign dbg_instr  = instr;
  assign dbg_aluout = aluout;

  flopenr #(32) pcreg    (clk, reset, pcen, pcnext, pc);
  mux2    #(32) adrmux   (pc, aluout, iord, adr);
  flopenr #(32) instrreg (clk, reset, irwrite, readdata, instr);
  flopr   #(32) datareg  (clk, reset, readdata, data);
  mux2    #(5)  regdstmux(instr[20:16], instr[15:11], regdst, writereg);
  mux2    #(32) wdmux    (aluout, data, memtoreg, wd3);
  regfile_dbg   rf       (clk, regwrite, instr[25:21], instr[20:16],
                          writereg, wd3, rd1, rd2, dbg_ra, dbg_rd);
  signext       se       (instr[15:0], signimm);
  sl2           immsh    (signimm, signimmsh);
  flopr   #(32) areg     (clk, reset, rd1, a);
  flopr   #(32) breg     (clk, reset, rd2, writedata);
  mux2    #(32) srcamux  (pc, a, alusrca, srca);
  mux4    #(32) srcbmux  (writedata, 32'd4, signimm, signimmsh, alusrcb, srcb);
  alu           u_alu    (srca, srcb, alucontrol, aluresult, zero);
  flopr   #(32) alureg   (clk, reset, aluresult, aluout);
  mux3    #(32) pcmux    (aluresult, aluout, {pc[31:28], instr[25:0], 2'b00}, pcsrc, pcnext);
endmodule

// ---------------------------------------------------------------- building blocks
module mux2 #(parameter WIDTH = 32)
            (input [WIDTH-1:0] d0, d1, input s, output [WIDTH-1:0] y);
  assign y = s ? d1 : d0;
endmodule

module mux3 #(parameter WIDTH = 32)
            (input [WIDTH-1:0] d0, d1, d2, input [1:0] s, output [WIDTH-1:0] y);
  assign y = s[1] ? d2 : (s[0] ? d1 : d0);
endmodule

module mux4 #(parameter WIDTH = 32)
            (input [WIDTH-1:0] d0, d1, d2, d3, input [1:0] s, output reg [WIDTH-1:0] y);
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

module regfile_dbg (input clk, we3, input [4:0] ra1, ra2, wa3, input [31:0] wd3,
                    output [31:0] rd1, rd2, input [4:0] dbg_ra, output [31:0] dbg_rd);
  reg [31:0] rf [31:0];
  integer i;
  initial begin
    for (i = 0; i < 32; i = i + 1) rf[i] = 32'b0;
  end
  always @(posedge clk)
    if (we3) rf[wa3] <= wd3;
  assign rd1    = (ra1    != 0) ? rf[ra1]    : 32'b0;
  assign rd2    = (ra2    != 0) ? rf[ra2]    : 32'b0;
  assign dbg_rd = (dbg_ra != 0) ? rf[dbg_ra] : 32'b0;
endmodule

module alu (input [31:0] a, b, input [2:0] alucontrol, output reg [31:0] result, output zero);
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
        6'b100000: alucontrol = 3'b010;
        6'b100010: alucontrol = 3'b110;
        6'b100100: alucontrol = 3'b000;
        6'b100101: alucontrol = 3'b001;
        6'b101010: alucontrol = 3'b111;
        default:   alucontrol = 3'b010;
      endcase
    endcase
endmodule

// ---------------------------------------------------------------- mem_dbg (Directed test for BNE)
module mem_dbg (input clk, we, input [31:0] a, wd, output [31:0] rd,
                input [5:0] dbg_a, output [31:0] dbg_rd);
  reg [31:0] RAM [0:63];
  integer i;
  initial begin
    for (i = 0; i < 64; i = i + 1) RAM[i] = 32'h00000000;
    // Directed test program cho BNE (ki?m tra c? not-taken, taken và v?ng l?p ð?m ngý?c):
    RAM[0] = 32'h20020003; // 0x00: addi $2, $0, 3        # bi?n ð?m v?ng l?p = 3
    RAM[1] = 32'h20030003; // 0x04: addi $3, $0, 3        # giá tr? so sánh = 3
    RAM[2] = 32'h14430004; // 0x08: bne  $2, $3, skip     # $2 == $3 (3==3) -> KHÔNG NH?Y (not taken)
    RAM[3] = 32'h20040000; // 0x0C: addi $4, $0, 0        # $4 = 0 (t?ng c?ng d?n)
    RAM[4] = 32'h20840002; // 0x10: loop: addi $4, $4, 2  # $4 += 2 (l?p 3 l?n -> $4 = 6)
    RAM[5] = 32'h2042ffff; // 0x14: addi $2, $2, -1       # $2 -= 1
    RAM[6] = 32'h1440fffd; // 0x18: bne  $2, $0, loop     # $2 != 0 -> NH?Y LÙI v? 0x10 (taken)
    RAM[7] = 32'h20840001; // 0x1C: skip: addi $4, $4, 1  # $4 = 6 + 1 = 7
    RAM[8] = 32'hac040054; // 0x20: sw   $4, 84($0)       # Mem[84] = 7 -> b?t ðèn done!
    RAM[9] = 32'h08000009; // 0x24: halt: j halt
  end
  assign rd     = RAM[a[7:2]];
  assign dbg_rd = RAM[dbg_a];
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