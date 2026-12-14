`timescale 1ns/1ps

// 32 x 32-bit register file.
// Two normal read ports and one debug read port.
// Register 0 always reads as zero.
module regfile (
    input         clk,
    input         we3,
    input  [4:0]  ra1,
    input  [4:0]  ra2,
    input  [4:0]  wa3,
    input  [31:0] wd3,
    output [31:0] rd1,
    output [31:0] rd2,
    input  [4:0]  ra3,
    output [31:0] rd3
);
    reg [31:0] rf [0:31];

    always @(posedge clk) begin
        if (we3)
            rf[wa3] <= wd3;
    end

    assign rd1 = (ra1 != 5'd0) ? rf[ra1] : 32'b0;
    assign rd2 = (ra2 != 5'd0) ? rf[ra2] : 32'b0;
    assign rd3 = (ra3 != 5'd0) ? rf[ra3] : 32'b0;
endmodule


// Synchronize an active-low key and generate one pulse per press.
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
            pulse      <= key_sync_d & ~key_sync;
        end
    end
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


// Experiment 7 top-level.
// SW[17:13] = register A: write address and read port 1 address.
// SW[12:8]  = register B: read port 2 address.
// SW[7:0]   = data to write, zero-extended to 32 bits.
// Press KEY0 to write R[A] = data.
// HEX7..HEX4 display R[A][15:0]; HEX3..HEX0 display R[B][15:0].
module lab4_ex7 (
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
    wire        wr;
    wire        key_held;
    wire [31:0] rd1;
    wire [31:0] rd2;
    wire [31:0] show;

    // KEY0 is active-low. A press creates a one-clock write pulse.
    // KEY1 is used as the synchronizer reset, and is active-low.
    key_pulse kp (
        .clk     (CLOCK_50),
        .rst_n   (KEY[1]),
        .key_n   (KEY[0]),
        .pulse   (wr),
        .pressed (key_held)
    );

    regfile rf (
        .clk  (CLOCK_50),
        .we3  (wr),
        .ra1  (SW[17:13]),
        .ra2  (SW[12:8]),
        .wa3  (SW[17:13]),
        .wd3  ({24'b0, SW[7:0]}),
        .rd1  (rd1),
        .rd2  (rd2),
        .ra3  (5'd0),
        .rd3  ()
    );

    assign show  = {rd1[15:0], rd2[15:0]};
    assign LEDR  = SW;
    assign LEDG  = {8'b0, ~KEY[0]};

    hex7seg h7 (.hex(show[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(show[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(show[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(show[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(show[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(show[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(show[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(show[3:0]),   .seg(HEX0));
endmodule


// Simulation testbench. Not used for FPGA synthesis.
module tb_regfile;
    reg         clk;
    reg         we3;
    reg  [4:0]  ra1;
    reg  [4:0]  ra2;
    reg  [4:0]  wa3;
    reg  [4:0]  ra3;
    reg  [31:0] wd3;

    wire [31:0] rd1;
    wire [31:0] rd2;
    wire [31:0] rd3;

    integer i;
    integer errors;

    regfile dut (
        .clk  (clk),
        .we3  (we3),
        .ra1  (ra1),
        .ra2  (ra2),
        .wa3  (wa3),
        .wd3  (wd3),
        .rd1  (rd1),
        .rd2  (rd2),
        .ra3  (ra3),
        .rd3  (rd3)
    );

    always #5 clk = ~clk;

    function [31:0] pat;
        input integer r;
        begin
            if (r == 0)
                pat = 32'b0;
            else
                pat = r * 32'h01010101;
        end
    endfunction

    initial begin
        clk    = 1'b0;
        we3    = 1'b0;
        ra1    = 5'd0;
        ra2    = 5'd0;
        ra3    = 5'd0;
        wa3    = 5'd0;
        wd3    = 32'b0;
        errors = 0;

        // Write R[i] = i * 0x01010101.
        we3 = 1'b1;
        for (i = 0; i < 32; i = i + 1) begin
            @(negedge clk);
            wa3 = i;
            wd3 = i * 32'h01010101;
        end

        @(negedge clk);
        we3 = 1'b0;

        // Read and check all three ports.
        for (i = 0; i < 32; i = i + 1) begin
            ra1 = i;
            ra2 = 31 - i;
            ra3 = (i + 7) % 32;
            #1;

            if ((rd1 !== pat(i)) ||
                (rd2 !== pat(31 - i)) ||
                (rd3 !== pat((i + 7) % 32))) begin
                $display(
                    "ERROR: r%0d=%h r%0d=%h r%0d=%h",
                    i, rd1, 31 - i, rd2, (i + 7) % 32, rd3
                );
                errors = errors + 1;
            end
        end

        // Verify that we3=0 prevents a write to R5.
        @(negedge clk);
        wa3 = 5'd5;
        wd3 = 32'hDEADBEEF;
        we3 = 1'b0;
        @(negedge clk);
        ra1 = 5'd5;
        #1;

        if (rd1 !== pat(5)) begin
            $display("ERROR: register changed while we3=0");
            errors = errors + 1;
        end

        ra1 = 5'd0;
        ra2 = 5'd31;
        #1;
        $display("$0 = %h   $31 = %h", rd1, rd2);

        $display(
            "regfile: %0d errors -> %s",
            errors,
            errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule