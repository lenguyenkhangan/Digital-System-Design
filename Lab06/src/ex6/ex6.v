// ex6.v - Lab Exercise 6 (dp_fetch) on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE
//   Top-level entity = ex6
//   Controls:
//     KEY[0] = reset (active low)
//     KEY[1] = step clock (1 press = 1 rising edge, active low)
//     SW[0]  = PCEn
//     SW[1]  = IRWrite
//     SW[9]  = Display select: 0 -> IR (32-bit), 1 -> PC (32-bit)
//   Outputs:
//     HEX7..HEX0 = 32-bit IR or PC (full 8 hex digits)
//     LEDR[1:0]  = {IRWrite, PCEn}
//     LEDR[7:2]  = PC[7:2] (word address)

// ---------------------------------------------------------------- top level
module ex6 (input         CLOCK_50,
            input  [3:0]  KEY,
            input  [17:0] SW,
            output [17:0] LEDR,
            output [8:0]  LEDG,
            output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire        rst, step;
  wire [31:0] adr, readdata, pc, instr, disp;

  debounce #(.N(19)) d1 (.clk(CLOCK_50), .btn(~KEY[0]), .q(rst));
  debounce #(.N(19)) d2 (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  dp_fetch dut (.clk(step),
                .reset(rst),
                .pcen(SW[0]),
                .irwrite(SW[1]),
                .adr(adr),
                .readdata(readdata),
                .pc(pc),
                .instr(instr));

  mem u_mem (.clk(step),
             .we(1'b0),
             .a(adr),
             .wd(32'b0),
             .rd(readdata));

  assign disp = SW[9] ? pc : instr;          // SW[9]=0: IR, SW[9]=1: PC
  assign LEDR = {10'b0, pc[7:2], SW[1:0]};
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

// ---------------------------------------------------------------- dp_fetch (src/dp_fetch.v)
module dp_fetch (input         clk, reset,
                 input         pcen, irwrite,
                 output [31:0] adr,
                 input  [31:0] readdata,
                 output [31:0] pc, instr);
  wire [31:0] aluresult;
  wire        zero;

  flopenr #(32) pcreg    (clk, reset, pcen, aluresult, pc);
  assign adr = pc;
  flopenr #(32) instrreg (clk, reset, irwrite, readdata, instr);
  alu           u_alu    (pc, 32'd4, 3'b010, aluresult, zero);
endmodule

// ---------------------------------------------------------------- flopenr (src/flopenr.v)
module flopenr #(parameter WIDTH = 32)
               (input                  clk, reset, en,
                input      [WIDTH-1:0] d,
                output reg [WIDTH-1:0] q);
  always @(posedge clk or posedge reset)
    if (reset)   q <= 0;
    else if (en) q <= d;
endmodule

// ---------------------------------------------------------------- alu (src/alu.v)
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

// ---------------------------------------------------------------- mem (built-in memfile.dat)
module mem (input         clk, we,
            input  [31:0] a,
            input  [31:0] wd,
            output [31:0] rd);
  reg [31:0] RAM [0:63];
  integer i;

  initial begin
    for (i = 0; i < 64; i = i + 1) RAM[i] = 32'h00000000;
    RAM[0]  = 32'h20020005; // addi $2, $0, 5
    RAM[1]  = 32'h2003000c; // addi $3, $0, 12
    RAM[2]  = 32'h2067fff7; // addi $7, $3, -9
    RAM[3]  = 32'h00e22025; // or   $4, $7, $2
    RAM[4]  = 32'h00642824; // and  $5, $3, $4
    RAM[5]  = 32'h00a42820; // add  $5, $5, $4
    RAM[6]  = 32'h10a7000a; // beq  $5, $7, end
    RAM[7]  = 32'h0064202a; // slt  $4, $3, $4
    RAM[8]  = 32'h10800001; // beq  $4, $0, around
    RAM[9]  = 32'h20050000; // addi $5, $0, 0
    RAM[10] = 32'h00e2202a; // slt  $4, $7, $2
    RAM[11] = 32'h00853820; // add  $7, $4, $5
    RAM[12] = 32'h00e23822; // sub  $7, $7, $2
    RAM[13] = 32'hac670044; // sw   $7, 68($3)
    RAM[14] = 32'h8c020050; // lw   $2, 80($0)
    RAM[15] = 32'h08000011; // j    end
    RAM[16] = 32'h20020001; // addi $2, $0, 1
    RAM[17] = 32'hac020054; // sw   $2, 84($0)
  end

  assign rd = RAM[a[7:2]];
  always @(posedge clk)
    if (we) RAM[a[7:2]] <= wd;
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