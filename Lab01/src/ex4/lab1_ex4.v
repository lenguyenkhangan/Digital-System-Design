// Top-level: A = SW[7:4], B = SW[3:0], Cin = SW[8]
//            Sum = LEDG[3:0], Cout = LEDG[4]
module lab1_ex4(SW, LEDG, LEDR);
	input  [17:0] SW;
	output [7:0]  LEDG;
	output [17:0] LEDR;

	assign LEDR      = SW;
	assign LEDG[7:5] = 3'b0;

	// Change model here: four_bit_adder_STRU / Four_bit_Adder_DF / Four_bit_Adder_BH
	four_bit_adder_STRU DUT ( .cin(SW[8]), .a(SW[7:4]), .b(SW[3:0]), .s(LEDG[3:0]), .cout(LEDG[4]) );
	// Four_bit_Adder_DF DUT ( .Cin(SW[8]), .A(SW[7:4]), .B(SW[3:0]), .Sum(LEDG[3:0]), .Cout(LEDG[4]) );
	// Four_bit_Adder_BH DUT ( .Cin(SW[8]), .A(SW[7:4]), .B(SW[3:0]), .Sum(LEDG[3:0]), .Cout(LEDG[4]) );
endmodule

//Structural Model:
module full_adder_STRU(a,b,cin,Sum,Carry);
	output Sum,Carry;
	input a,b,cin;
	wire x,y,z;
	xor g1(x,a,b);
	xor g2(Sum,x,cin);
	and g3(y,x,cin);
	and g4(z,a,b);
	or  g5(Carry,y,z);
endmodule

module four_bit_adder_STRU(cin,a,b,s,cout);
	input [3:0] a,b;
	input cin;
	output [3:0] s;
	output cout;
	wire [2:0] w_carry;
	full_adder_STRU  C1(a[0],b[0],cin,s[0], w_carry[0]);
	full_adder_STRU  C2(a[1],b[1], w_carry[0],s[1], w_carry[1]);
	full_adder_STRU  C3(a[2],b[2], w_carry[1],s[2], w_carry[2]);
	full_adder_STRU  C4(a[3],b[3], w_carry[2],s[3], cout);
endmodule

//Dataflow model:
module Four_bit_Adder_DF(A,B,Cin,Sum,Cout);
input [3:0] A,B;
input Cin;
output wire [3:0]Sum;
output wire Cout;
wire [4:0]temp;
assign temp=A+B+Cin;
assign Sum=temp[3:0];
assign Cout=temp[4];
endmodule

//Behavioral model:
module Four_bit_Adder_BH(A,B,Cin,Sum,Cout);
	input [3:0] A,B;
	input Cin;
	output reg [3:0] Sum;
	output reg Cout;
	reg c;           // carry between two bits
	integer i;
	always @(*) begin
		c = Cin;
		for (i = 0; i < 4; i = i + 1) begin
			Sum[i] = A[i] ^ B[i] ^ c;
			c = (A[i] & B[i]) | (A[i] & c) | (B[i] & c);
		end
		Cout = c;
	end
endmodule
