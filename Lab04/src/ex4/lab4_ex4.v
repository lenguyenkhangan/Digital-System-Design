`timescale 1ns/1ps

// Instruction ROM: 64 words x 32 bits.
// a is a word address: byte address = a * 4.
module imem (
    input      [5:0]  a,
    output     [31:0] rd
);
    reg [31:0] RAM [0:63];

    initial begin
        $readmemh("lab4_prog.dat", RAM);
    end

    assign rd = RAM[a];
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


// Quartus top-level entity: lab4_ex4.
// SW[5:0] selects the ROM word; HEX7..HEX0 display that instruction.
module lab4_ex4 (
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
    wire [31:0] instr;

    imem instruction_memory (
        .a  (SW[5:0]),
        .rd (instr)
    );

    assign LEDR = SW;
    assign LEDG = 9'b0;

    hex7seg h7 (.hex(instr[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(instr[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(instr[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(instr[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(instr[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(instr[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(instr[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(instr[3:0]),   .seg(HEX0));
endmodule


// Simulation testbench.
// Use tb_imem for simulation and lab4_ex4 for FPGA compilation.
module tb_imem;
    reg  [5:0]  a;
    wire [31:0] rd;

    reg  [31:0] expect_word [0:7];
    integer i;
    integer errors;

    imem dut (
        .a  (a),
        .rd (rd)
    );

    initial begin
        errors = 0;

        expect_word[0] = 32'h20080020;
        expect_word[1] = 32'h20090037;
        expect_word[2] = 32'h01098024;
        expect_word[3] = 32'h01098025;
        expect_word[4] = 32'hac100004;
        expect_word[5] = 32'hac080008;
        expect_word[6] = 32'h01098820;
        expect_word[7] = 32'h01099022;

        $display("word  byte_addr  instruction");

        for (i = 0; i < 32; i = i + 1) begin
            a = i;
            #1;

            $display("%2d    %h         %h", i, i * 4, rd);

            if ((i < 8) && (rd !== expect_word[i])) begin
                $display(
                    "ERROR word %0d = %h, expected %h",
                    i, rd, expect_word[i]
                );
                errors = errors + 1;
            end
        end

        a = 6'd31;
        #1;
        if (rd !== 32'h0800001f) begin
            $display("ERROR word 31 = %h, expected 0800001f", rd);
            errors = errors + 1;
        end

        a = 6'd40;
        #1;
        if (rd !== 32'h00000000) begin
            $display("ERROR word 40 = %h, expected 00000000", rd);
            errors = errors + 1;
        end

        $display(
            "imem: %0d errors -> %s",
            errors,
            errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule