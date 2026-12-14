`timescale 1ns/1ps

// 32-bit adder. Carry-out is discarded.
module adder (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] y
);
    assign y = a + b;
endmodule


// Active-low seven-segment decoder for the DE2 HEX displays.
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


// Experiment 2 top-level.
// SW[15:8] = signed 8-bit a
// SW[7:0]  = signed 8-bit b
// SW[17]   = 0: display y[15:0], 1: display y[31:16]
// HEX7..HEX6 = a, HEX5..HEX4 = b, HEX3..HEX0 = selected part of y
module lab4_ex2 (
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
    wire [31:0] a;
    wire [31:0] b;
    wire [31:0] y;
    wire [31:0] show;

    // Sign-extend the two 8-bit switch values to 32 bits.
    assign a = {{24{SW[15]}}, SW[15:8]};
    assign b = {{24{SW[7]}},  SW[7:0]};

    adder add_inst (
        .a (a),
        .b (b),
        .y (y)
    );

    // Display a, b, and either the low or high 16 bits of the result.
    assign show = {
        a[7:0],
        b[7:0],
        (SW[17] ? y[31:16] : y[15:0])
    };

    assign LEDR = SW;
    assign LEDG = 9'b0;

    hex7seg h7 (.hex(show[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(show[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(show[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(show[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(show[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(show[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(show[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(show[3:0]),   .seg(HEX0));
endmodule


// Simulation testbench for the adder.
// Select lab4_ex2 as the Quartus top-level entity for FPGA compilation.
module tb_adder;
    reg  [31:0] a;
    reg  [31:0] b;
    wire [31:0] y;

    integer i;
    integer errors;

    adder dut (
        .a (a),
        .b (b),
        .y (y)
    );

    task check;
        begin
            #1;
            if (y !== (a + b)) begin
                $display(
                    "ERROR: %h + %h = %h, expected %h",
                    a, b, y, (a + b)
                );
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        errors = 0;

        a = 32'h00000000; b = 32'h00000004; check;
        a = 32'hFFFFFFFC; b = 32'h00000004; check;
        a = 32'h00000020; b = 32'hFFFFFFE0; check;
        a = 32'h7FFFFFFF; b = 32'h00000001; check;

        for (i = 0; i < 1000; i = i + 1) begin
            a = $random;
            b = $random;
            check;
        end

        $display(
            "adder: 1004 tests, %0d errors -> %s",
            errors,
            errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule