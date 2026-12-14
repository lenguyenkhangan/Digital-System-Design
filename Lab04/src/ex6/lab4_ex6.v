`timescale 1ns/1ps

// 2-to-1 multiplexer.
module mux2 #(parameter WIDTH = 32) (
    input  [WIDTH-1:0] d0,
    input  [WIDTH-1:0] d1,
    input              s,
    output [WIDTH-1:0] y
);
    assign y = s ? d1 : d0;
endmodule


// Sign-extend a 16-bit immediate to 32 bits.
module signext (
    input  [15:0] a,
    output [31:0] y
);
    assign y = {{16{a[15]}}, a};
endmodule


// Shift left by 2 bits.
module sl2 (
    input  [31:0] a,
    output [31:0] y
);
    assign y = {a[29:0], 2'b00};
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


// Experiment 6 top-level.
// SW[15:0] = immediate.
// SW[17] = 0: display sign-extended immediate.
// SW[17] = 1: display sign-extended immediate shifted left by 2.
module lab4_ex6 (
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
    wire [31:0] signimm;
    wire [31:0] signimmsh;
    wire [31:0] y;

    signext se (
        .a (SW[15:0]),
        .y (signimm)
    );

    sl2 sh (
        .a (signimm),
        .y (signimmsh)
    );

    mux2 #(32) mux (
        .d0 (signimm),
        .d1 (signimmsh),
        .s  (SW[17]),
        .y  (y)
    );

    assign LEDR = SW;
    assign LEDG = 9'b0;

    hex7seg h7 (.hex(y[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(y[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(y[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(y[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(y[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(y[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(y[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(y[3:0]),   .seg(HEX0));
endmodule


// Simulation testbench. Not used for FPGA synthesis.
module tb_signext;
    reg  [15:0] imm;
    wire [31:0] se;
    wire [31:0] sh;

    reg  [31:0] exp_se;
    reg  [31:0] exp_sh;
    integer errors;

    signext dut_signext (
        .a (imm),
        .y (se)
    );

    sl2 dut_sl2 (
        .a (se),
        .y (sh)
    );

    task check;
        input [15:0] test_imm;
        input [31:0] expected_se;
        input [31:0] expected_sh;
        begin
            imm    = test_imm;
            exp_se = expected_se;
            exp_sh = expected_sh;
            #1;

            if ((se !== exp_se) || (sh !== exp_sh)) begin
                $display(
                    "ERROR imm=%h signext=%h (expected %h) sl2=%h (expected %h)",
                    imm, se, exp_se, sh, exp_sh
                );
                errors = errors + 1;
            end
            else begin
                $display("imm=%h signext=%h sl2=%h ok", imm, se, sh);
            end
        end
    endtask

    initial begin
        errors = 0;

        check(16'h0005, 32'h00000005, 32'h00000014);
        check(16'h7FFF, 32'h00007FFF, 32'h0001FFFC);
        check(16'hFFF7, 32'hFFFFFFF7, 32'hFFFFFFDC);
        check(16'h8000, 32'hFFFF8000, 32'hFFFE0000);
        check(16'h0001, 32'h00000001, 32'h00000004);

        $display(
            "signext/sl2: %0d errors -> %s",
            errors,
            errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule