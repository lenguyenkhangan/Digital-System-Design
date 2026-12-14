// ================= TOP-LEVEL cho kit DE2 =================
// a = SW[1], b = SW[0]
// SW[17:16] ch?n model: 00 = Dataflow, 01 = Behavioral, 10/11 = Gate-level
// LEDG[6:0] = AND, OR, NOT, NAND, NOR, XOR, XNOR
module lab1_ex1(SW, LEDG, LEDR);
	input  [17:0] SW;
	output [7:0]  LEDG;
	output [17:0] LEDR;

	wire [6:0] y_df, y_bh, y_gl;

	assign LEDR    = SW;     // LED ð? hi?n th? tr?ng thái switch
	assign LEDG[7] = 1'b0;

	allgate_DF U_DF ( .a(SW[1]), .b(SW[0]),
	                  .yand(y_df[6]), .yor(y_df[5]), .ynot(y_df[4]), .ynand(y_df[3]),
	                  .ynor(y_df[2]), .yxor(y_df[1]), .yxnor(y_df[0]) );

	allgate_BH U_BH ( .a(SW[1]), .b(SW[0]),
	                  .yand(y_bh[6]), .yor(y_bh[5]), .ynot(y_bh[4]), .ynand(y_bh[3]),
	                  .ynor(y_bh[2]), .yxor(y_bh[1]), .yxnor(y_bh[0]) );

	allgate_GL U_GL ( .a(SW[1]), .b(SW[0]),
	                  .yand(y_gl[6]), .yor(y_gl[5]), .ynot(y_gl[4]), .ynand(y_gl[3]),
	                  .ynor(y_gl[2]), .yxor(y_gl[1]), .yxnor(y_gl[0]) );

	assign LEDG[6:0] = (SW[17:16] == 2'b00) ? y_df :
	                   (SW[17:16] == 2'b01) ? y_bh : y_gl;
endmodule

// ---------- 1. Dataflow model ----------
module allgate_DF ( a, b, yand, yor, ynot, ynand, ynor, yxor, yxnor );
	input  a, b;
	output yand, yor, ynot, ynand, ynor, yxor, yxnor;

	assign yand  = a & b;
	assign yor   = a | b;
	assign ynot  = ~a;
	assign ynand = ~(a & b);
	assign ynor  = ~(a | b);
	assign yxor  = a ^ b;
	assign yxnor = ~(a ^ b);
endmodule

// ---------- 2. Behavioral model ----------
module allgate_BH ( a, b, yand, yor, ynot, ynand, ynor, yxor, yxnor );
	input  a, b;
	output reg yand, yor, ynot, ynand, ynor, yxor, yxnor;

	always @(*) begin
		yand  = a & b;
		yor   = a | b;
		ynot  = ~a;
		ynand = ~(a & b);
		ynor  = ~(a | b);
		yxor  = a ^ b;
		yxnor = ~(a ^ b);
	end
endmodule

// ---------- 3. Gate-level (structural) model ----------
module allgate_GL ( a, b, yand, yor, ynot, ynand, ynor, yxor, yxnor );
	input  a, b;
	output yand, yor, ynot, ynand, ynor, yxor, yxnor;

	and  G1(yand,  a, b);
	or   G2(yor,   a, b);
	not  G3(ynot,  a);
	nand G4(ynand, a, b);
	nor  G5(ynor,  a, b);
	xor  G6(yxor,  a, b);
	xnor G7(yxnor, a, b);
endmodule

