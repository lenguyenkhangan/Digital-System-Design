`timescale 1ns/1ps

// 32-bit register with asynchronous active-high reset and clock enable.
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


// PC register plus PC + 4 adder.
module pc_inc (
    input         clk,
    input         reset,
    input         en,
    output [31:0] pc,
    output [31:0] pcplus4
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


// 64-word instruction ROM, loaded from lab4_prog.dat.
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


// Instruction fetch datapath: PC -> instruction memory.
module fetch (
    input         clk,
    input         reset,
    input         en,
    output [31:0] pc,
    output [31:0] instr
);
    wire [31:0] pcplus4;

    pc_inc pcu (
        .clk     (clk),
        .reset   (reset),
        .en      (en),
        .pc      (pc),
        .pcplus4 (pcplus4)
    );

    // MIPS instruction addresses are byte addresses; divide by 4 for ROM word address.
    imem instruction_memory (
        .a  (pc[7:2]),
        .rd (instr)
    );
endmodule


// Synchronize active-low key and generate one pulse on each press.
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


// Generate a one-clock-cycle tick every COUNT input clock cycles.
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


// Experiment 5 FPGA top-level.
// KEY0 steps once when SW17=0.
// SW17=1 runs one step per second.
// KEY1 resets the PC.
// SW16=0 displays instruction; SW16=1 displays PC.
module lab4_ex5 (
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
    wire [31:0] instr;
    wire [31:0] show;

    key_pulse kp (
        .clk     (CLOCK_50),
        .rst_n   (KEY[1]),
        .key_n   (KEY[0]),
        .pulse   (step),
        .pressed (key_held)
    );

    tick_gen #(50000000) tg (
        .clk  (CLOCK_50),
        .rst_n(KEY[1]),
        .tick (tick)
    );

    assign en = SW[17] ? tick : step;

    fetch fetch_unit (
        .clk   (CLOCK_50),
        .reset (~KEY[1]),
        .en    (en),
        .pc    (pc),
        .instr (instr)
    );

    assign show = SW[16] ? pc : instr;

    assign LEDR = {SW[17], SW[16], 8'b0, pc[7:0]};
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


// Simulation testbench. Not used for FPGA synthesis.
module tb_fetch;
    reg         clk;
    reg         reset;
    reg         en;
    wire [31:0] pc;
    wire [31:0] instr;

    reg  [31:0] prog [0:63];
    integer i;
    integer errors;

    fetch dut (
        .clk   (clk),
        .reset (reset),
        .en    (en),
        .pc    (pc),
        .instr (instr)
    );

    always #5 clk = ~clk;

    initial begin
        clk    = 1'b0;
        reset  = 1'b1;
        en     = 1'b1;
        errors = 0;

        $readmemh("lab4_prog.dat", prog);

        #22;
        reset = 1'b0;

        // Five enabled steps.
        repeat (5) begin
            @(negedge clk);
            if (instr !== prog[pc[7:2]]) begin
                $display("ERROR: pc=%h instr=%h", pc, instr);
                errors = errors + 1;
            end
        end

        // Hold PC for two cycles.
        en = 1'b0;
        repeat (2) @(negedge clk);

        // Five more enabled steps.
        en = 1'b1;
        repeat (5) begin
            @(negedge clk);
            if (instr !== prog[pc[7:2]]) begin
                $display("ERROR: pc=%h instr=%h", pc, instr);
                errors = errors + 1;
            end
        end

        if (pc !== 32'h00000028) begin
            $display("ERROR: pc=%h, expected 00000028", pc);
            errors = errors + 1;
        end

        $display(
            "fetch: pc=%h, %0d errors -> %s",
            pc, errors, errors ? "FAIL" : "PASS"
        );
        $finish;
    end
endmodule