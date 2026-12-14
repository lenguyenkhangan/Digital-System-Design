`timescale 1ns/1ps

// 32-bit register with asynchronous, active-high reset and clock enable.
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


// 32-bit adder. Carry-out is discarded.
module adder (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] y
);
    assign y = a + b;
endmodule


// Synchronize the active-low key and generate one pulse per press.
// pressed stays high while the key is held down.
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


// Generate a one-clock-cycle tick every COUNT clock cycles.
module tick_gen #(parameter COUNT = 50000000) (
    input      clk,
    input      rst_n,
    output reg tick
);
    reg [31:0] count;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 32'd0;
            tick  <= 1'b0;
        end
        else if (count == COUNT - 1) begin
            count <= 32'd0;
            tick  <= 1'b1;
        end
        else begin
            count <= count + 1'b1;
            tick  <= 1'b0;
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


// Experiment 3 top-level: PC = PC + 4.
// KEY0 steps once when SW17=0.
// SW17=1 runs one step per second.
// KEY1 resets the PC.
module lab4_ex3 (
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
    wire        step;
    wire        key_held;
    wire        tick;
    wire        en;
    wire [31:0] pc;
    wire [31:0] pcplus4;
    wire [31:0] show;
    reg         blink;

    // KEY[1] is active-low and resets the key synchronizer and timer.
    key_pulse kp (
        .clk     (CLOCK_50),
        .rst_n   (KEY[1]),
        .key_n   (KEY[0]),
        .pulse   (step),
        .pressed (key_held)
    );

    tick_gen #(50000000) tg (
        .clk   (CLOCK_50),
        .rst_n (KEY[1]),
        .tick  (tick)
    );

    // Use the button pulse for manual stepping or the timer tick for run mode.
    assign en = SW[17] ? tick : step;

    pc_inc pcu (
        .clk     (CLOCK_50),
        .reset   (~KEY[1]),
        .en      (en),
        .pc      (pc),
        .pcplus4 (pcplus4)
    );

    always @(posedge CLOCK_50 or negedge KEY[1]) begin
        if (!KEY[1])
            blink <= 1'b0;
        else if (en)
            blink <= ~blink;
    end

    // HEX7..HEX4 show pc[15:0]; HEX3..HEX0 show pcplus4[15:0].
    assign show = {pc[15:0], pcplus4[15:0]};

    assign LEDR = {SW[17], 9'b0, pc[7:0]};
    assign LEDG = {8'b0, blink};

    hex7seg h7 (.hex(show[31:28]), .seg(HEX7));
    hex7seg h6 (.hex(show[27:24]), .seg(HEX6));
    hex7seg h5 (.hex(show[23:20]), .seg(HEX5));
    hex7seg h4 (.hex(show[19:16]), .seg(HEX4));
    hex7seg h3 (.hex(show[15:12]), .seg(HEX3));
    hex7seg h2 (.hex(show[11:8]),  .seg(HEX2));
    hex7seg h1 (.hex(show[7:4]),   .seg(HEX1));
    hex7seg h0 (.hex(show[3:0]),   .seg(HEX0));
endmodule


// PC register plus its PC + 4 adder.
module pc_inc (
    input          clk,
    input          reset,
    input          en,
    output [31:0]  pc,
    output [31:0]  pcplus4
);
    flopenr #(32) pcreg (
        .clk   (clk),
        .reset (reset),
        .en    (en),
        .d     (pcplus4),
        .q     (pc)
    );

    adder pcadd1 (
        .a (pc),
        .b (32'd4),
        .y (pcplus4)
    );
endmodule


// Simulation testbench. Use tb_pc_inc as the simulator top-level
// when running this testbench; use lab4_ex3 for FPGA compilation.
module tb_pc_inc;
    reg         clk;
    reg         reset;
    reg         en;
    wire [31:0] pc;
    wire [31:0] pcplus4;

    reg  [31:0] exp_pc;
    integer     i;
    integer     errors;

    pc_inc dut (
        .clk     (clk),
        .reset   (reset),
        .en      (en),
        .pc      (pc),
        .pcplus4 (pcplus4)
    );

    always #5 clk = ~clk;

    always @(negedge clk) begin
        if (!reset) begin
            if ((pc !== exp_pc) || (pcplus4 !== (exp_pc + 32'd4))) begin
                $display(
                    "%4t ERROR pc=%h pcplus4=%h expected pc=%h pcplus4=%h",
                    $time, pc, pcplus4, exp_pc, exp_pc + 32'd4
                );
                errors = errors + 1;
            end
        end
    end

    always @(posedge clk) begin
        if (reset)
            exp_pc <= 32'd0;
        else if (en)
            exp_pc <= exp_pc + 32'd4;
    end

    initial begin
        clk    = 1'b0;
        reset  = 1'b1;
        en     = 1'b1;
        exp_pc = 32'd0;
        errors = 0;

        #22 reset = 1'b0;

        repeat (6) @(negedge clk);

        en = 1'b0;
        repeat (3) @(negedge clk);

        en = 1'b1;
        repeat (4) @(negedge clk);

        for (i = 0; i < 20; i = i + 1) begin
            en = $random;
            @(negedge clk);
        end

        $display(
            "pc_inc: final pc=%h, %0d errors -> %s",
            pc, errors, errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule