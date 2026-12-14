// ex0.v - Lab Exercise 0 on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Top-level entity = ex0 (same name as the Quartus project)
//   SW[9:0] -> LEDR[9:0] and, as a hex number, -> HEX3..HEX0 (LAB = 0)
//   KEY[0] = reset, KEY[1] = step (active low, not used by LAB 0)

// ---------------------------------------------------------------- top level
module ex0 (input         CLOCK_50,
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

  lab_demos #(.LAB(0)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
                             .sw(SW[9:0]), .led(led), .hex(hex));

  assign LEDR = {8'b0, led};                         // LEDR[17:10] off
  assign LEDG = 9'b0;                                // green LEDs off

  hex7seg h0 (.x(hex[3:0]),   .seg(HEX0));
  hex7seg h1 (.x(hex[7:4]),   .seg(HEX1));
  hex7seg h2 (.x(hex[11:8]),  .seg(HEX2));
  hex7seg h3 (.x(hex[15:12]), .seg(HEX3));
  assign HEX4 = 7'b1111111;                          // active low: all segments off
  assign HEX5 = 7'b1111111;
  assign HEX6 = 7'b1111111;
  assign HEX7 = 7'b1111111;
endmodule

// ---------------------------------------------------------------- lab_demos (LAB = 0 only)
// lab_demos: board-independent FPGA exercise; only the LAB = 0 part is kept here
//   so this file needs no module from src/
module lab_demos #(parameter LAB = 0)
                 (input         clk,                 // board clock (not used by LAB 0)
                  input         btn_reset, btn_step,
                  input  [9:0]  sw,
                  output [9:0]  led,
                  output [15:0] hex);
  assign led = sw;                                   // switches -> LEDs
  assign hex = {6'b0, sw};                           // switches -> 4 hex digits
endmodule

// ---------------------------------------------------------------- hex7seg
// hex7seg: hexadecimal digit -> seven segments, ACTIVE LOW (0 = segment on)
//   seg = {g, f, e, d, c, b, a}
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
      4'hE: seg = 7'b0000110;  default: seg = 7'b0001110;   // F
    endcase
endmodule

// ---------------------------------------------------------------- debounce
// debounce: synchronise a push button and accept a new level only when it has
//   been stable for 2^N board clocks (N = 19 -> about 10 ms at 50 MHz)
module debounce #(parameter N = 19)
                (input  clk, btn,
                 output reg q = 0);
  reg [1:0]   sync = 0;                  // 2-flip-flop synchroniser
  reg [N-1:0] cnt  = 0;
  always @(posedge clk) begin
    sync <= {sync[0], btn};
    if (sync[1] == q) cnt <= 0;          // input equals output: nothing to do
    else begin
      cnt <= cnt + 1'b1;
      if (&cnt) q <= sync[1];            // stable long enough: take it
    end
  end
endmodule
