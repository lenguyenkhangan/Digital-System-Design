// ex1.v - Lab Exercise 1 on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Top-level entity = ex1
//   LAB = 1: mux4 #(2)  d0 = SW[1:0], d1 = SW[3:2], d2 = SW[5:4], d3 = SW[7:6], s = SW[9:8]
//            y -> LEDR[1:0] and HEX0

// ---------------------------------------------------------------- top level
module ex1 (input         CLOCK_50,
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

  lab_demos #(.LAB(1)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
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

// ---------------------------------------------------------------- lab_demos (LAB = 1 only)
module lab_demos #(parameter LAB = 1)
                 (input         clk,
                  input         btn_reset, btn_step,
                  input  [9:0]  sw,
                  output [9:0]  led,
                  output [15:0] hex);
  wire [1:0] y;
  mux4 #(2) m (sw[1:0], sw[3:2], sw[5:4], sw[7:6], sw[9:8], y);
  assign led = {8'b0, y};
  assign hex = {14'b0, y};
endmodule

// ---------------------------------------------------------------- mux4 (src/mux4.v)
module mux4 #(parameter WIDTH = 32)
            (input      [WIDTH-1:0] d0, d1, d2, d3,
             input      [1:0]       s,
             output reg [WIDTH-1:0] y);
  always @(*)
    case (s)
      2'b00: y = d0;
      2'b01: y = d1;
      2'b10: y = d2;
      2'b11: y = d3;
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
