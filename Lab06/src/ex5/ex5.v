// ex5.v - Lab Exercise 5 on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Top-level entity = ex5
//   LAB = 5: Browse the unified Instruction / Data Memory (18-word program built-in)
//     SW[5:0] = word address (byte address = {SW[5:0], 2'b00})
//     SW[9]   = 0: lower 16 bits (rd[15:0]),  1: upper 16 bits (rd[31:16])
//     HEX3..HEX0 = selected 16 bits of Mem[word]

// ---------------------------------------------------------------- top level
module ex5 (input         CLOCK_50,
            input  [3:0]  KEY,
            input  [17:0] SW,
            output [17:0] LEDR,
            output [8:0]  LEDG,
            output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire        rst, step;
  wire [15:0] hex;
  wire [9:0]  led;

  debounce #(.N(19)) d1 (.clk(CLOCK_50), .btn(~KEY[0]), .q(rst));    // not used in LAB 5
  debounce #(.N(19)) d2 (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  lab_demos #(.LAB(5)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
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

// ---------------------------------------------------------------- lab_demos (LAB = 5 only)
module lab_demos #(parameter LAB = 5)
                 (input         clk,
                  input         btn_reset, btn_step,
                  input  [9:0]  sw,
                  output [9:0]  led,
                  output [15:0] hex);
  wire [31:0] rd;

  mem u_mem (.clk(clk),
             .we(1'b0),
             .a({24'b0, sw[5:0], 2'b00}),
             .wd(32'b0),
             .rd(rd));

  assign led = 10'b0;
  assign hex = sw[9] ? rd[31:16] : rd[15:0]; // SW[9]=1: upper half, SW[9]=0: lower half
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

  assign rd = RAM[a[7:2]];                   // word aligned, 64 words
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