// Small circuits for the report questions of Lab 2. SIMULATION ONLY - they were
// not compiled into the board projects. Compile together with lab2_all.v.

// Ex2 Q4: the ALU for N bits. The V equations keep their form; only the index
// of the sign bit changes from 3 to N-1.
module alu_n #(parameter N = 8)
  (input [N-1:0] a, b, input [2:0] op, output reg [N-1:0] y,
   output reg c, output reg v, output z, output n);
  reg [N:0] t;
  always @(*) begin
    t = 0; y = 0; c = 1'b0; v = 1'b0;
    case (op)
      3'b000: begin t = {1'b0, a} + {1'b0, b};         {c, y} = t;
                    v = (a[N-1] == b[N-1]) && (y[N-1] != a[N-1]); end
      3'b001: begin t = {1'b0, a} + {1'b0, ~b} + 1'b1; {c, y} = t;
                    v = (a[N-1] != b[N-1]) && (y[N-1] != a[N-1]); end
      3'b010: y = a & b;
      3'b011: y = a | b;
      3'b100: y = a ^ b;
      3'b101: y = ~a;
      3'b110: begin y = a << 1; c = a[N-1]; end
      3'b111: begin y = a >> 1; c = a[0];   end
    endcase
  end
  assign z = (y == 0);
  assign n = y[N-1];
endmodule

// Ex4 Q3: hours 00..23. The ones digit wraps at 9, but also at 3 when the tens
// digit is 2, so both digits must be watched together.
module hour_counter (input clk, rst_n, clr, en, output reg [3:0] h1, h0);
  always @(posedge clk or negedge rst_n)
    if (!rst_n)                        {h1, h0} <= 8'h00;
    else if (clr)                      {h1, h0} <= 8'h00;
    else if (en) begin
      if (h1 == 4'd2 && h0 == 4'd3)    {h1, h0} <= 8'h00;      // 23 -> 00
      else if (h0 == 4'd9)       begin h0 <= 4'd0; h1 <= h1 + 1'b1; end
      else                             h0 <= h0 + 1'b1;
    end
endmodule

// Ex4 Q4: the WRONG carry, without en
module bcd_counter_bad #(parameter [3:0] MAX = 4'd9)
  (input clk, input rst_n, input clr, input en, output reg [3:0] q, output co);
  always @(posedge clk or negedge rst_n)
    if (!rst_n)   q <= 4'd0;
    else if (clr) q <= 4'd0;
    else if (en)  q <= (q == MAX) ? 4'd0 : q + 1'b1;
  assign co = (q == MAX);              // BUG on purpose
endmodule

// Ex5 Q2: LFSR with the taps q[7] ^ q[6]
module lfsr_76 (input clk, rst_n, input [7:0] seed, input load, output reg [7:0] q);
  always @(posedge clk or negedge rst_n)
    if (!rst_n)    q <= 8'h01;
    else if (load) q <= seed;
    else           q <= {q[6:0], q[7] ^ q[6]};
endmodule

// Ex5 Q3: electronic die. While KEY2 is held the face follows the fast LFSR;
// 0 and 7 are not taken. When KEY2 is released the last good value stays.
module die (input clk, input rst_n, input key_n, input [7:0] rnd, output reg [2:0] face);
  always @(posedge clk or negedge rst_n)
    if (!rst_n)                                          face <= 3'd1;
    else if (!key_n && rnd[2:0] != 3'd0 && rnd[2:0] != 3'd7) face <= rnd[2:0];
endmodule
