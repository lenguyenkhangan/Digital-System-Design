// ex4.v - Lab Exercise 4 on the Terasic DE2 (Cyclone II EP2C35F672C6), ONE FILE for Quartus
//   Top-level entity = ex4
//   LAB = 4: Register File write and read back
//     SW[4:0] = address (ra1, wa3), SW[9:5] = 5-bit write data (zero-extended)
//     KEY[1]  = step (write clock, WE3 = 1; active low)
//     HEX3..HEX0 = R[address] (lower 16 bits); $0 always reads 0

// ---------------------------------------------------------------- top level
module ex4 (input         CLOCK_50,
            input  [3:0]  KEY,
            input  [17:0] SW,
            output [17:0] LEDR,
            output [8:0]  LEDG,
            output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire        rst, step;
  wire [15:0] hex;
  wire [9:0]  led;

  debounce #(.N(19)) d1 (.clk(CLOCK_50), .btn(~KEY[0]), .q(rst));    // keys are active low (reset not used in LAB 4)
  debounce #(.N(19)) d2 (.clk(CLOCK_50), .btn(~KEY[1]), .q(step));

  lab_demos #(.LAB(4)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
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

// ---------------------------------------------------------------- lab_demos (LAB = 4 only)
module lab_demos #(parameter LAB = 4)
                 (input         clk,
                  input         btn_reset, btn_step,
                  input  [9:0]  sw,
                  output [9:0]  led,
                  output [15:0] hex);
  wire [31:0] rd1, rd2;

  regfile rf (.clk(btn_step),               // step button = write clock
              .we3(1'b1),
              .ra1(sw[4:0]),
              .ra2(5'b0),
              .wa3(sw[4:0]),
              .wd3({27'b0, sw[9:5]}),
              .rd1(rd1),
              .rd2(rd2));

  assign led = 10'b0;
  assign hex = rd1[15:0];                   // HEX3..HEX0 = R[sw[4:0]]
endmodule

// ---------------------------------------------------------------- regfile (src/regfile.v)
module regfile (input         clk,
                input         we3,
                input  [4:0]  ra1, ra2, wa3,
                input  [31:0] wd3,
                output [31:0] rd1, rd2);
  reg [31:0] rf [31:0];

  always @(posedge clk)
    if (we3) rf[wa3] <= wd3;

  assign rd1 = (ra1 != 0) ? rf[ra1] : 32'b0;
  assign rd2 = (ra2 != 0) ? rf[ra2] : 32'b0;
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