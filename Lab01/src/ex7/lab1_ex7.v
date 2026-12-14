// Top-level: D = SW[15:0], S1S0 = SW17 SW16, S3S2 = KEY1 KEY0 (press = 1), Y = LEDG0
module lab1_ex7(SW, KEY, LEDG, LEDR);
	input  [17:0] SW;
	input  [3:0]  KEY;
	output [7:0]  LEDG;
	output [17:0] LEDR;

	assign LEDR      = SW;
	assign LEDG[7:1] = 7'b0;

	mux161_structural DUT ( .d(SW[15:0]), .s0(SW[16]), .s1(SW[17]),
	                        .s2(~KEY[0]), .s3(~KEY[1]), .y(LEDG[0]) );
endmodule

// 16:1 MUX built from five 4:1 MUX (structural)
module mux161_structural (d, s0, s1, s2, s3, y);
	input [15:0] d;
	input s0, s1, s2, s3;
	output y;
	wire m0, m1, m2, m3;

	// T?ng 1: 4 con MUX 4:1 dùng S1 S0
	mux41_structural M0 (d[0],  d[1],  d[2],  d[3],  s0, s1, m0);
	mux41_structural M1 (d[4],  d[5],  d[6],  d[7],  s0, s1, m1);
	mux41_structural M2 (d[8],  d[9],  d[10], d[11], s0, s1, m2);
	mux41_structural M3 (d[12], d[13], d[14], d[15], s0, s1, m3);

	// T?ng 2: 1 con MUX 4:1 dùng S3 S2
	mux41_structural M4 (m0, m1, m2, m3, s2, s3, y);
endmodule

// 4:1 MUX (structural)
module mux41_structural (i0,i1,i2,i3,s0,s1,y);
	input i0,i1,i2,i3,s0,s1;
	output y;
	wire n_s0,n_s1,a0,a1,a2,a3;
	not g0(n_s0,s0);
	not g1(n_s1,s1);
	and g2(a0,i0,n_s1,n_s0);
	and g3(a1,i1,n_s1,s0);
	and g4(a2,i2,s1,n_s0);
	and g5(a3,i3,s1,s0);
	or  g6(y,a0,a1,a2,a3);
endmodule