//Dataflow model:
module mux21_data_flow(i0,i1,sel,y);
	input i0,i1,sel;
	output y;
	assign y =(i0&(~sel))|(i1&sel);
endmodule

//Behavior Model :
module mux21_Behavioural (i0,i1,sel,y);
	input i0,i1,sel;
	output y;
	reg y;
	always @(*)
begin
	if (sel == 0) y = i0;
	else          y = i1;
end
endmodule

//Structural Model:

module mux21_structural(i0,i1,sel,y);
	input i0,i1,sel;
	output y;
	wire net1,net2,net3;
	not g1(net1,sel);
	and g2(net2,i1,sel);
	and g3(net3,i0,net1);
	or g4(y,net3,net2);
endmodule

// Top-level: i0 = SW0, i1 = SW1, sel = SW2, y = LEDG0
module lab1_ex5(SW, LEDG, LEDR);
	input  [17:0] SW;
	output [7:0]  LEDG;
	output [17:0] LEDR;

	assign LEDR      = SW;
	assign LEDG[7:1] = 7'b0;

	// Change model here: mux21_data_flow / mux21_Behavioural / mux21_structural
	mux21_data_flow DUT ( .i0(SW[0]), .i1(SW[1]), .sel(SW[2]), .y(LEDG[0]) );
endmodule
