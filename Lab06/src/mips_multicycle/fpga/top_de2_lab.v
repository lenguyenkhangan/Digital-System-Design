// top_de2_lab: Labs 0-5 and 9 on the Terasic DE2 (Cyclone II EP2C35F672C6) - set LAB below
//   SW[9:0] = inputs, LEDR[9:0] = outputs, HEX3..HEX0 = hex, KEY[0] = reset, KEY[1] = step
//   Same structure as top_de10lite_lab.v; port names match DE2_pin_assignments_Cyclone_II.csv
module top_de2_lab #(parameter LAB = 0)
                   (input         CLOCK_50,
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

  lab_demos #(.LAB(LAB)) demo (.clk(CLOCK_50), .btn_reset(rst), .btn_step(step),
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
