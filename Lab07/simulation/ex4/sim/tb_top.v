module tb_top;
  reg [17:0] SW; wire [17:0] LEDR; wire [8:0] LEDG; wire [6:0] H0,H1,H2,H3,H4,H5,H6,H7; integer i;
  lab7_ex4 u(SW, LEDR, LEDG, H0,H1,H2,H3,H4,H5,H6,H7);
  initial for (i = 0; i < 10; i = i + 1) begin SW = i; #1;
    $display("SW=%0d  LEDR9..3=%b  LEDR2..0=%b  digits %h %h %h 0", i, LEDR[9:3], LEDR[2:0], SW[3:0], u.aluop, u.alucontrol); end
endmodule
