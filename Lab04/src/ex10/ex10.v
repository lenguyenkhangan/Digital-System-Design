`timescale 1ns/1ps

// ============================================================================
// 1. TOP-LEVEL MODULE (DE2 - Cyclone II EP2C35F672C6) - EXPERIMENT 10
// ============================================================================
module lab4_e10_top (
  input         CLOCK_50,
  input  [3:0]  KEY,
  input  [17:0] SW,
  output [17:0] LEDR,
  output [8:0]  LEDG,
  output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7
);
  wire        exec, load;
  wire [31:0] srca, srcb, aluout, rdval;
  wire        zero;

  // ---- debug ----
  wire        p2;                       // KEY2 debounced (held = 1)
  reg  [25:0] hb = 26'd0;               // heartbeat counter
  always @(posedge CLOCK_50) hb <= hb + 1'b1;

  // Debounce + 1-clock pulse for KEY0 (execute) and KEY2 (load)
  key_pulse kp0 (.clk(CLOCK_50), .rst_n(1'b1), .key_n(KEY[0]), .pulse(exec), .pressed());
  key_pulse kp2 (.clk(CLOCK_50), .rst_n(1'b1), .key_n(KEY[2]), .pulse(load), .pressed(p2));

  // R-type datapath (Register File + ALU + Mux)
  rtype_dp dp (
    .clk        (CLOCK_50),
    .we         (exec | load),
    .load       (load),
    .rs         (SW[9:5]),
    .rt         (SW[4:0]),
    .rd         (SW[14:10]),
    .alucontrol (SW[17:15]),
    .imm        ({22'b0, SW[9:0]}),
    .srca       (srca),
    .srcb       (srcb),
    .aluout     (aluout),
    .rdval      (rdval),
    .zero       (zero)
  );

  wire [31:0] show = {rdval[15:0], aluout[15:0]};
  assign LEDR = SW;

  // LEDG8 = KEY2 raw, LEDG7 = KEY2 debounced, LEDG6 = heartbeat, LEDG0 = zero
  assign LEDG = {~KEY[2], p2, hb[25], 5'b0, zero};

  // HEX7-4 = R[rd][15:0], HEX3-0 = ALUout[15:0]
  hex7seg h7 (.hex(show[31:28]), .seg(HEX7));
  hex7seg h6 (.hex(show[27:24]), .seg(HEX6));
  hex7seg h5 (.hex(show[23:20]), .seg(HEX5));
  hex7seg h4 (.hex(show[19:16]), .seg(HEX4));
  hex7seg h3 (.hex(show[15:12]), .seg(HEX3));
  hex7seg h2 (.hex(show[11:8]),  .seg(HEX2));
  hex7seg h1 (.hex(show[7:4]),   .seg(HEX1));
  hex7seg h0 (.hex(show[3:0]),   .seg(HEX0));
endmodule

// ============================================================================
// 2. R-TYPE DATAPATH
// ============================================================================
module rtype_dp (
  input         clk,
  input         we, load,
  input  [4:0]  rs, rt, rd,
  input  [2:0]  alucontrol,
  input  [31:0] imm,
  output [31:0] srca, srcb, aluout, rdval,
  output        zero
);
  wire [31:0] wd;

  regfile    rf    (.clk(clk), .we3(we), .ra1(rs), .ra2(rt), .wa3(rd), .wd3(wd),
                    .rd1(srca), .rd2(srcb), .ra3(rd), .rd3(rdval));
  alu        alu0  (.a(srca), .b(srcb), .alucontrol(alucontrol), .result(aluout), .zero(zero));
  mux2 #(32) wdmux (.d0(aluout), .d1(imm), .s(load), .y(wd));
endmodule

// ============================================================================
// 3. REGISTER FILE (32 x 32-bit, 3 read ports, 1 write port)
// ============================================================================
module regfile (
  input         clk,
  input         we3,
  input  [4:0]  ra1, ra2, wa3,
  input  [31:0] wd3,
  output [31:0] rd1, rd2,
  input  [4:0]  ra3,
  output [31:0] rd3
);
  reg [31:0] rf [31:0];

  always @(posedge clk)
    if (we3) rf[wa3] <= wd3;

  assign rd1 = (ra1 != 0) ? rf[ra1] : 32'b0;
  assign rd2 = (ra2 != 0) ? rf[ra2] : 32'b0;
  assign rd3 = (ra3 != 0) ? rf[ra3] : 32'b0;
endmodule

// ============================================================================
// 4. 32-BIT ALU
// 000 AND, 001 OR, 010 ADD, 110 SUB, 111 SLT
// ============================================================================
module alu (
  input      [31:0] a, b,
  input      [2:0]  alucontrol,
  output reg [31:0] result,
  output            zero
);
  wire [31:0] bb  = alucontrol[2] ? ~b : b;
  wire [31:0] sum = a + bb + alucontrol[2];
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

// ============================================================================
// 5. 2:1 MULTIPLEXER
// ============================================================================
module mux2 #(parameter WIDTH = 32) (
  input  [WIDTH-1:0] d0, d1,
  input              s,
  output [WIDTH-1:0] y
);
  assign y = s ? d1 : d0;
endmodule

// ============================================================================
// 6. BOARD HELPERS: key_pulse (debounce) & hex7seg
// ============================================================================
module key_pulse (
  input      clk, rst_n, key_n,
  output reg pulse,
  output     pressed
);
  reg [1:0]  sync   = 2'b11;
  reg [19:0] cnt    = 20'd0;
  reg        stable = 1'b1;
  reg        prev   = 1'b1;

  assign pressed = ~stable;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      sync   <= 2'b11;
      cnt    <= 20'd0;
      stable <= 1'b1;
      prev   <= 1'b1;
      pulse  <= 1'b0;
    end else begin
      sync <= {sync[0], key_n};
      if (sync[1] == stable) begin
        cnt <= 20'd0;
      end else begin
        cnt <= cnt + 20'd1;
        if (&cnt) stable <= sync[1];   // ~20 ms filter at 50 MHz
      end
      prev  <= stable;
      pulse <= prev & ~stable;          // 1 pulse when key is pressed
    end
  end
endmodule

module hex7seg (
  input      [3:0] hex,
  output reg [6:0] seg
);
  always @(*)
    case (hex)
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