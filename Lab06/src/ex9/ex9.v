// ex9.v - Lab Exercise 9 on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Top-level entity = ex9
//   LAB = 9: Main Controller FSM (maindec) clocked by push button
//     SW[5:0]    = opcode (lw=100011, sw=101011, R=000000, beq=000100, addi=001000, j=000010)
//     KEY[0]     = reset -> S0 (active low)
//     KEY[1]     = step clock: 1 press = 1 state transition (active low)
//     LEDR[9:4]  = {PCWrite, MemWrite, IRWrite, RegWrite, ALUSrcA, Branch}
//     LEDR[3:0]  = state (0..11)
//     HEX3       = state (0..B)
//     HEX2..HEX0 = {3'b0, IorD, MemtoReg, RegDst, ALUSrcB[1:0], PCSrc[1:0], ALUOp[1:0]}

// ---------------------------------------------------------------- top level
module ex9 (input         CLOCK_50,
            input  [3:0]  KEY,
            input  [17:0] SW,
            output [17:0] LEDR,
            output [8:0]  LEDG,
            output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire        rst, step;
  wire [15:0] hex;
  wire [9:0]  led;

  debounce #(.N(19)) d1 (.clk(CLOCK_50), .btn(~KEY[0]), .q(rst));    // keys are active low
  debounce #(.N(19)) d2 (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  lab_demos #(.LAB(9)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
                             .sw(SW[9:0]), .led(led), .hex(hex));

  assign LEDR = {8'b0, led};
  assign LEDG = 9'b0;

  hex7seg h0 (.x(hex[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(hex[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(hex[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(hex[15:12]), .seg(HEX3));
  assign HEX4 = 7'b1111111;
  assign HEX5 = 7'b1111111;
  assign HEX6 = 7'b1111111;
  assign HEX7 = 7'b1111111;
endmodule

// ---------------------------------------------------------------- lab_demos (LAB = 9 only)
module lab_demos #(parameter LAB = 9)
                 (input         clk,
                  input         btn_reset, btn_step,
                  input  [9:0]  sw,
                  output [9:0]  led,
                  output [15:0] hex);
  wire       pcwrite, memwrite, irwrite, regwrite, alusrca, branch;
  wire       iord, memtoreg, regdst;
  wire [1:0] alusrcb, pcsrc, aluop;
  wire [3:0] state;

  maindec md (.clk(btn_step),
              .reset(btn_reset),
              .op(sw[5:0]),
              .pcwrite(pcwrite), .memwrite(memwrite), .irwrite(irwrite),
              .regwrite(regwrite), .alusrca(alusrca), .branch(branch),
              .iord(iord), .memtoreg(memtoreg), .regdst(regdst),
              .alusrcb(alusrcb), .pcsrc(pcsrc), .aluop(aluop),
              .state(state));

  assign led = {pcwrite, memwrite, irwrite, regwrite, alusrca, branch, state};
  assign hex = {state, 3'b000, iord, memtoreg, regdst, alusrcb, pcsrc, aluop};
endmodule

// ---------------------------------------------------------------- maindec (src/maindec.v)
module maindec (input            clk, reset,
                input      [5:0] op,
                output           pcwrite, memwrite, irwrite, regwrite,
                output           alusrca, branch, iord, memtoreg, regdst,
                output     [1:0] alusrcb, pcsrc, aluop,
                output reg [3:0] state);
  parameter FETCH   = 4'd0;   // S0
  parameter DECODE  = 4'd1;   // S1
  parameter MEMADR  = 4'd2;   // S2
  parameter MEMRD   = 4'd3;   // S3
  parameter MEMWB   = 4'd4;   // S4
  parameter MEMWR   = 4'd5;   // S5
  parameter RTYPEEX = 4'd6;   // S6
  parameter RTYPEWB = 4'd7;   // S7
  parameter BEQEX   = 4'd8;   // S8
  parameter ADDIEX  = 4'd9;   // S9
  parameter ADDIWB  = 4'd10;  // S10
  parameter JEX     = 4'd11;  // S11

  parameter LW    = 6'b100011, SW   = 6'b101011, RTYPE = 6'b000000;
  parameter BEQ   = 6'b000100, ADDI = 6'b001000, J     = 6'b000010;

  reg [3:0]  nextstate;
  reg [14:0] controls;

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
      ADDIEX:  nextstate = ADDIWB;
      ADDIWB:  nextstate = FETCH;
      JEX:     nextstate = FETCH;
      default: nextstate = FETCH;
    endcase

  assign {pcwrite, memwrite, irwrite, regwrite, alusrca, branch, iord,
          memtoreg, regdst, alusrcb, pcsrc, aluop} = controls;

  always @(*)
    case (state)                 // pmirabimr  bb pp aa
      FETCH:   controls = 15'b101000000_01_00_00;
      DECODE:  controls = 15'b000000000_11_00_00;
      MEMADR:  controls = 15'b000010000_10_00_00;
      MEMRD:   controls = 15'b000000100_00_00_00;
      MEMWB:   controls = 15'b000100010_00_00_00;
      MEMWR:   controls = 15'b010000100_00_00_00;
      RTYPEEX: controls = 15'b000010000_00_00_10;
      RTYPEWB: controls = 15'b000100001_00_00_00;
      BEQEX:   controls = 15'b000011000_00_01_01;
      ADDIEX:  controls = 15'b000010000_10_00_00;
      ADDIWB:  controls = 15'b000100000_00_00_00;
      JEX:     controls = 15'b100000000_00_10_00;
      default: controls = 15'b000000000_00_00_00;
    endcase
endmodule

// ---------------------------------------------------------------- hex7seg
module hex7seg (input      [3:0] x,
                output reg [6:0] seg);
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

// ---------------------------------------------------------------- debounce
module debounce #(parameter N = 19)
                (input  clk, btn,
                 output reg q = 0);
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