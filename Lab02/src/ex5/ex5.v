// ============================================================================
//  DSD Lab 2 - Experiment 5 : Shift registers - "Knight Rider" light bar and
//  8-bit LFSR pseudo-random generator (Full standalone file)
// ============================================================================

// ---------------------------------------------------------------------------
// 1. tick_gen (L?y t? Bài 4)
// ---------------------------------------------------------------------------
module tick_gen #(parameter N = 50000000)
  (input clk, input rst_n, output reg tick);
  reg [25:0] cnt;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt  <= 0;
      tick <= 1'b0;
    end
    else if (cnt == N-1) begin
      cnt  <= 0;
      tick <= 1'b1;
    end
    else begin
      cnt  <= cnt + 1'b1;
      tick <= 1'b0;
    end
  end
endmodule

// ---------------------------------------------------------------------------
// 2. hex7seg (L?y t? Bài 4)
// ---------------------------------------------------------------------------
module hex7seg (input [3:0] hex, output reg [6:0] seg);
  always @(*) begin
    case (hex)                  //  gfedcba
      4'h0: seg = 7'b1000000;
      4'h1: seg = 7'b1111001;
      4'h2: seg = 7'b0100100;
      4'h3: seg = 7'b0110000;
      4'h4: seg = 7'b0011001;
      4'h5: seg = 7'b0010010;
      4'h6: seg = 7'b0000010;
      4'h7: seg = 7'b1111000;
      4'h8: seg = 7'b0000000;
      4'h9: seg = 7'b0010000;
      4'hA: seg = 7'b0001000;
      4'hB: seg = 7'b0000011;
      4'hC: seg = 7'b1000110;
      4'hD: seg = 7'b0100001;
      4'hE: seg = 7'b0000110;
      4'hF: seg = 7'b0001110;
      default: seg = 7'b1111111;
    endcase
  end
endmodule

// ---------------------------------------------------------------------------
// 3. knight_rider : m?t ðèn LED sáng ch?y n?y qua l?i gi?a N ðèn LED
// ---------------------------------------------------------------------------
module knight_rider #(parameter N = 18)
  (input clk, input rst_n, input en, output reg [N-1:0] q);
  reg dir; // 1 = d?ch trái (v? phía MSB), 0 = d?ch ph?i (v? phía LSB)

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      q   <= {{(N-1){1'b0}}, 1'b1};
      dir <= 1'b1;
    end
    else if (en) begin
      if (dir) begin
        q <= {q[N-2:0], 1'b0};
        if (q[N-2]) dir <= 1'b0;
      end
      else begin
        q <= {1'b0, q[N-1:1]};
        if (q[1])   dir <= 1'b1;
      end
    end
  end
endmodule

// ---------------------------------------------------------------------------
// 4. lfsr8 : B? t?o s? gi? ng?u nhiên 8-bit, ða th?c x^8 + x^6 + x^5 + x^4 + 1
// ---------------------------------------------------------------------------
module lfsr8 (input clk, input rst_n, input en, input load, input [7:0] seed,
              output reg [7:0] q);
  wire fb;
  assign fb = q[7] ^ q[5] ^ q[4] ^ q[3];

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      q <= 8'h01;
    end
    else if (load) begin
      q <= (seed == 8'h00) ? 8'h01 : seed;
    end
    else if (en) begin
      q <= {q[6:0], fb};
    end
  end
endmodule

// ---------------------------------------------------------------------------
// 5. Top level : lab2_ex5
// ---------------------------------------------------------------------------
module lab2_ex5 #(parameter integer CLK_HZ = 50_000_000)
  (input CLOCK_50, input [3:0] KEY, input [17:0] SW,
   output [17:0] LEDR, output [8:0] LEDG,
   output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  
  wire clk   = CLOCK_50;
  wire rst_n = KEY[3];
  wire t2, t5, t10, t20, tick;
  wire [7:0] rnd;

  tick_gen #(.N(CLK_HZ / 2))  g2  (.clk(clk), .rst_n(rst_n), .tick(t2));
  tick_gen #(.N(CLK_HZ / 5))  g5  (.clk(clk), .rst_n(rst_n), .tick(t5));
  tick_gen #(.N(CLK_HZ / 10)) g10 (.clk(clk), .rst_n(rst_n), .tick(t10));
  tick_gen #(.N(CLK_HZ / 20)) g20 (.clk(clk), .rst_n(rst_n), .tick(t20));
  
  assign tick = (SW[1:0] == 2'd0) ? t2  :
                (SW[1:0] == 2'd1) ? t5  :
                (SW[1:0] == 2'd2) ? t10 : t20;

  knight_rider #(18) u_kr  (.clk(clk), .rst_n(rst_n), .en(tick), .q(LEDR));
  lfsr8              u_rnd (.clk(clk), .rst_n(rst_n), .en(t5 & SW[2]), .load(~KEY[1]),
                            .seed(SW[17:10]), .q(rnd));

  assign LEDG = {8'b0, SW[2]};
  
  hex7seg h0 (.hex(rnd[3:0]),    .seg(HEX0));
  hex7seg h1 (.hex(rnd[7:4]),    .seg(HEX1));
  hex7seg h4 (.hex(SW[13:10]),   .seg(HEX4));
  hex7seg h5 (.hex(SW[17:14]),   .seg(HEX5));
  assign HEX2 = 7'h7F, HEX3 = 7'h7F, HEX6 = 7'h7F, HEX7 = 7'h7F;
endmodule