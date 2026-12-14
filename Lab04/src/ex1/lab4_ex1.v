`timescale 1ns/1ps

// WIDTH-bit register with asynchronous, active-high reset.
module flopr #(parameter WIDTH = 32) (
    input                  clk,
    input                  reset,
    input      [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= {WIDTH{1'b0}};
        else
            q <= d;
    end
endmodule


// WIDTH-bit register with asynchronous, active-high reset and clock enable.
module flopenr #(parameter WIDTH = 32) (
    input                  clk,
    input                  reset,
    input                  en,
    input      [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= {WIDTH{1'b0}};
        else if (en)
            q <= d;
    end
endmodule


// Synchronize the active-low key and produce one clock pulse on a press.
// pressed is high for as long as the key is held down.
module key_pulse (
    input  clk,
    input  rst_n,
    input  key_n,
    output reg pulse,
    output      pressed
);
    reg key_meta;
    reg key_sync;
    reg key_sync_d;

    assign pressed = ~key_sync;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_meta   <= 1'b1;
            key_sync   <= 1'b1;
            key_sync_d <= 1'b1;
            pulse      <= 1'b0;
        end
        else begin
            key_meta   <= key_n;
            key_sync   <= key_meta;
            key_sync_d <= key_sync;

            // Active-low key: pulse once when it transitions to pressed.
            pulse <= key_sync_d & ~key_sync;
        end
    end
endmodule


// Seven-segment decoder for active-low DE2 HEX displays.
// seg[6:0] corresponds to HEX[6:0].
module hex7seg (
    input      [3:0] hex,
    output reg [6:0] seg
);
    always @(*) begin
        case (hex)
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


// Quartus top-level entity: lab4_ex1
// SW[17:0] loads into the register when KEY[0] is pressed.
// KEY[1] resets the register. HEX7..HEX0 display the 32-bit value.
module lab4_ex1 (
    input         CLOCK_50,
    input  [3:0]  KEY,
    input  [17:0] SW,
    output [17:0] LEDR,
    output [8:0]  LEDG,
    output [6:0]  HEX0,
    output [6:0]  HEX1,
    output [6:0]  HEX2,
    output [6:0]  HEX3,
    output [6:0]  HEX4,
    output [6:0]  HEX5,
    output [6:0]  HEX6,
    output [6:0]  HEX7
);
    wire        load;
    wire        held;
    wire [31:0] q;

    // KEY[1] is active-low on DE2, so invert it for active-high reset.
    // Use KEY[1] as the synchronizer's active-low reset as well.
    key_pulse kp (
        .clk     (CLOCK_50),
        .rst_n   (KEY[1]),
        .key_n   (KEY[0]),
        .pulse   (load),
        .pressed (held)
    );

    flopenr #(32) pcreg (
        .clk   (CLOCK_50),
        .reset (~KEY[1]),
        .en    (load),
        .d     ({14'b0, SW}),
        .q     (q)
    );

    assign LEDR = SW;
    assign LEDG = {8'b0, held};

    hex7seg h7 (.hex(q[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(q[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(q[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(q[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(q[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(q[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(q[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(q[3:0]),   .seg(HEX0));
endmodule