`timescale 1ns/1ps

// 32-bit ALU.
// alucontrol:
// 000 = AND
// 001 = OR
// 010 = ADD
// 110 = SUB
// 111 = signed SLT
module alu (
    input      [31:0] a,
    input      [31:0] b,
    input      [2:0]  alucontrol,
    output reg [31:0] result,
    output            zero
);
    wire [31:0] bb;
    wire [31:0] sum;
    wire        overflow;

    // Invert b for subtraction and signed comparison.
    assign bb = alucontrol[2] ? ~b : b;
    assign sum = a + bb + alucontrol[2];

    // Signed subtraction overflow correction for SLT.
    assign overflow = (a[31] ^ b[31]) & (a[31] ^ sum[31]);

    always @(*) begin
        case (alucontrol[1:0])
            2'b00:   result = a & bb;
            2'b01:   result = a | bb;
            2'b10:   result = sum;
            2'b11:   result = {31'b0, (sum[31] ^ overflow)};
            default: result = 32'b0;
        endcase
    end

    assign zero = (result == 32'b0);
endmodule


// Active-low seven-segment decoder for DE2 HEX displays.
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


// Experiment 8 top-level.
// SW[17:15] = ALU control.
// a = signed SW[13:7], b = signed SW[6:0].
// SW[14] = 0: display result; 1: display a and b.
// LEDG0 displays the ALU zero output.
module lab4_ex8 (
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
    wire [31:0] result;
    wire [31:0] show;
    wire        zero;

    // Sign-extend each 7-bit switch input to 32 bits.
    assign a = {{25{SW[13]}}, SW[13:7]};
    assign b = {{25{SW[6]}},  SW[6:0]};

    alu alu_unit (
        .a          (a),
        .b          (b),
        .alucontrol (SW[17:15]),
        .result     (result),
        .zero       (zero)
    );

    assign show  = SW[14] ? {a[15:0], b[15:0]} : result;
    assign LEDR  = SW;
    assign LEDG  = {8'b0, zero};

    hex7seg h7 (.hex(show[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(show[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(show[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(show[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(show[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(show[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(show[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(show[3:0]),   .seg(HEX0));
endmodule


// Self-contained ALU testbench. Not used for FPGA synthesis.
module tb_alu;
    reg  [31:0] a;
    reg  [31:0] b;
    reg  [2:0]  alucontrol;
    wire [31:0] result;
    wire        zero;

    integer errors;

    alu dut (
        .a          (a),
        .b          (b),
        .alucontrol (alucontrol),
        .result     (result),
        .zero       (zero)
    );

    task check;
        input [2:0]  ctl;
        input [31:0] test_a;
        input [31:0] test_b;
        input [31:0] expected_result;
        input        expected_zero;
        begin
            alucontrol = ctl;
            a = test_a;
            b = test_b;
            #1;

            if ((result !== expected_result) ||
                (zero !== expected_zero)) begin
                $display(
                    "ERROR ctl=%b a=%h b=%h -> result=%h zero=%b; expected result=%h zero=%b",
                    ctl, test_a, test_b, result, zero,
                    expected_result, expected_zero
                );
                errors = errors + 1;
            end
            else begin
                $display(
                    "ok ctl=%b a=%h b=%h -> result=%h zero=%b",
                    ctl, test_a, test_b, result, zero
                );
            end
        end
    endtask

    initial begin
        errors = 0;

        check(3'b000, 32'h0000000F, 32'h00000005, 32'h00000005, 1'b0);
        check(3'b001, 32'h00000008, 32'h00000003, 32'h0000000B, 1'b0);
        check(3'b010, 32'h00000005, 32'h00000003, 32'h00000008, 1'b0);
        check(3'b010, 32'hFFFFFFFC, 32'h00000004, 32'h00000000, 1'b1);
        check(3'b110, 32'h00000009, 32'h00000004, 32'h00000005, 1'b0);
        check(3'b110, 32'h00000007, 32'h00000007, 32'h00000000, 1'b1);
        check(3'b111, 32'h00000003, 32'h00000005, 32'h00000001, 1'b0);
        check(3'b111, 32'hFFFFFFFB, 32'h00000002, 32'h00000001, 1'b0);

        $display(
            "alu: 8 vectors, %0d errors -> %s",
            errors,
            errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule