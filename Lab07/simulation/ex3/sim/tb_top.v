module tb_top;
  reg [17:0] SW; wire [17:0] LEDR; wire [8:0] LEDG; wire [6:0] H0,H1,H2,H3,H4,H5,H6,H7;
  lab7_ex3 u(SW, LEDR, LEDG, H0,H1,H2,H3,H4,H5,H6,H7);
  task t(input [3:0] a, b, input [1:0] s);
    begin SW = {8'b0, s, b, a}; #1; $display("a=%h b=%h sw9:8=%b -> digits %h zero(LEDR9)=%b", a, b, s, u.y[15:0], LEDR[9]); end
  endtask
  initial begin t(3,2,0); t(3,3,1); t(2,4'hD,1); t(8,1,3); t(6,3,2); end
endmodule
