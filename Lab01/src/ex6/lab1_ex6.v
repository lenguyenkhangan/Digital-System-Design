// Top-level: i0..i3 = SW0..SW3, s0 = SW16, s1 = SW17, y = LEDG0
module lab1_ex6(SW, LEDG, LEDR);
	input  [17:0] SW;
	output [7:0]  LEDG;
	output [17:0] LEDR;

	assign LEDR      = SW;
	assign LEDG[7:1] = 7'b0;

	// Change model here: mux41_structural / mux41_df / mux41beh_v1 / mux41beh_v2
	mux41_df DUT ( .i0(SW[0]), .i1(SW[1]), .i2(SW[2]), .i3(SW[3]),
	               .s0(SW[16]), .s1(SW[17]), .y(LEDG[0]) );
endmodule

// Structural Model:
module mux41_structural (i0,i1,i2,i3,s0,s1,y);
	input i0,i1,i2,i3,s0,s1;
	output y;
	wire n_s0,n_s1,a0,a1,a2,a3;
	not g0(n_s0,s0);
	not g1(n_s1,s1);
	and g2(a0,i0,n_s1,n_s0);   // s1s0 = 00
	and g3(a1,i1,n_s1,s0);     // s1s0 = 01
	and g4(a2,i2,s1,n_s0);     // s1s0 = 10
	and g5(a3,i3,s1,s0);       // s1s0 = 11
	or  g6(y,a0,a1,a2,a3);
endmodule

// Dataflow model:
module mux41_df (i0,i1,i2,i3,s0,s1,y);
	input i0,i1,i2,i3,s0,s1;
	output y;
	assign y = (i0 & ~s1 & ~s0) | (i1 & ~s1 & s0) | (i2 & s1 & ~s0) | (i3 & s1 & s0);
endmodule

// Behavior Model (if-else):
module mux41beh_v1 (i0,i1,i2,i3,s0,s1,y);
	input i0,i1,i2,i3,s0,s1;
	output reg y;
	always @(*)
	begin
		if      (s1==0 && s0==0) y = i0;
		else if (s1==0 && s0==1) y = i1;
		else if (s1==1 && s0==0) y = i2;
		else                     y = i3;
	end
endmodule

// Behavior Model (case):
module mux41beh_v2 (i0,i1,i2,i3,s0,s1,y);
	input i0,i1,i2,i3,s0,s1;
	output reg y;
	always @(*)
	begin
		case ({s1,s0})
			2'b00: y = i0;
			2'b01: y = i1;
			2'b10: y = i2;
			2'b11: y = i3;
		endcase
	end
endmodule