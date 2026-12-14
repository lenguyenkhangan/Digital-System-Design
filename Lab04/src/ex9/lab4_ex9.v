`timescale 1ns/1ps

// 64-word data memory.
// Read ports are combinational; writes occur on the rising clock edge.
module dmem (
    input         clk,
    input         we,
    input  [31:0] a,
    input  [31:0] wd,
    output [31:0] rd,
    input  [5:0]  a2,
    output [31:0] rd2
);
    reg [31:0] RAM [0:63];
    integer i;

    // Initialize all memory words to zero.
    initial begin
        for (i = 0; i < 64; i = i + 1)
            RAM[i] = 32'b0;
    end

    // Byte address a maps to word address a[7:2].
    assign rd  = RAM[a[7:2]];
    assign rd2 = RAM[a2];

    always @(posedge clk) begin
        if (we)
            RAM[a[7:2]] <= wd;
    end
endmodule


// Synchronize active-low key and generate one pulse per press.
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


// Experiment 9 top-level.
// SW[13:8] = word address (0..63).
// SW[7:0]  = byte value to write, zero-extended to 32 bits.
// SW[17]   = write mode enable.
// Press KEY0 to write the selected value.
// HEX7..HEX0 display the memory word at the selected address.
module lab4_ex9 (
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
    wire [31:0] rd;
    wire [31:0] rd2_unused;

    // KEY0 is active-low. KEY1 is not used to reset this experiment.
    key_pulse kp (
        .clk     (CLOCK_50),
        .rst_n   (1'b1),
        .key_n   (KEY[0]),
        .pulse   (wr),
        .pressed (key_held)
    );

    dmem data_memory (
        .clk (CLOCK_50),
        .we  (wr & SW[17]),
        .a   ({24'b0, SW[13:8], 2'b00}),
        .wd  ({24'b0, SW[7:0]}),
        .rd  (rd),
        .a2  (6'd0),
        .rd2 (rd2_unused)
    );

    assign LEDR = SW;
    assign LEDG = {8'b0, SW[17]};

    hex7seg h7 (.hex(rd[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(rd[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(rd[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(rd[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(rd[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(rd[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(rd[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(rd[3:0]),   .seg(HEX0));
endmodule


// Simulation testbench. Not used for FPGA synthesis.
module tb_dmem;
    reg         clk;
    reg         we;
    reg  [31:0] a;
    reg  [31:0] wd;
    wire [31:0] rd;
    wire [31:0] rd2;

    integer i;
    integer errors;

    dmem dut (
        .clk (clk),
        .we  (we),
        .a   (a),
        .wd  (wd),
        .rd  (rd),
        .a2  (6'd0),
        .rd2 (rd2)
    );

    always #5 clk = ~clk;

    task write_word;
        input [31:0] address;
        input [31:0] data;
        begin
            @(negedge clk);
            a  = address;
            wd = data;
            we = 1'b1;
            @(negedge clk);
            we = 1'b0;
        end
    endtask

    task check_word;
        input [31:0] address;
        input [31:0] expected;
        begin
            a = address;
            #1;
            if (rd !== expected) begin
                $display(
                    "ERROR mem[%0d] = %h, expected %h",
                    address, rd, expected
                );
                errors = errors + 1;
            end
            else begin
                $display("ok mem[%0d] = %h", address, rd);
            end
        end
    endtask

    initial begin
        clk    = 1'b0;
        we     = 1'b0;
        a      = 32'b0;
        wd     = 32'b0;
        errors = 0;

        check_word(32'd4, 32'd0);

        write_word(32'd4,   32'd55);
        write_word(32'd8,   32'd32);
        write_word(32'd252, 32'hCAFEF00D);

        check_word(32'd4,   32'd55);
        check_word(32'd8,   32'd32);
        check_word(32'd252, 32'hCAFEF00D);

        // The low two address bits are ignored.
        check_word(32'd5, 32'd55);

        // With write enable low, memory must not change.
        a  = 32'd8;
        wd = 32'hFFFFFFFF;
        we = 1'b0;
        #12;
        check_word(32'd8, 32'd32);

        // Fill all 64 words and check them.
        for (i = 0; i < 64; i = i + 1)
            write_word(i * 4, i * 3);

        for (i = 0; i < 64; i = i + 1) begin
            a = i * 4;
            #1;
            if (rd !== i * 3) begin
                $display("ERROR word %0d: got %h", i, rd);
                errors = errors + 1;
            end
        end

        $display(
            "dmem: %0d errors -> %s",
            errors,
            errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule