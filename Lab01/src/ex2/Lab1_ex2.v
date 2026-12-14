//Dataflow model:

module half_adder_dataflow(input a, b, output s, Cout);
  assign s = a ^ b;
  assign Cout = a & b;
endmodule

//Behavior Model :
module half_adder_behavior(sum,carry,a,b );
	output sum,carry;
	input a,b;
	reg sum,carry;
	always @(a,b) 
	begin
		sum   <= a ^ b;
		carry <= a&b  ;
	end
endmodule

//Gate-level (Structural Model)  :

module half_adder_structeral(input a, b, output s, Cout);
  xor G1(s,a,b);
  and G2(Cout,a,b);
endmodule

// Top-level: A = SW[1], B = SW[0], LEDG[1] = Sum, LEDG[0] = Carry
module Lab1_ex2(SW, LEDG, LEDR);
	input  [17:0] SW;
	output [7:0]  LEDG;
	output [17:0] LEDR;

	assign LEDR      = SW;
	assign LEDG[7:2] = 6'b0;

	half_adder_dataflow DUT ( .a(SW[1]), .b(SW[0]), .s(LEDG[1]), .Cout(LEDG[0]) );
	
endmodule
