module tb_top;
  reg [17:0] SW; wire [17:0] LEDR; wire [8:0] LEDG; wire [6:0] H0,H1,H2,H3,H4,H5,H6,H7;
  lab7_ex2 u(SW, LEDR, LEDG, H0,H1,H2,H3,H4,H5,H6,H7);
  task t(input [3:0] a, b, input [1:0] s, input [7:0] imm);
    begin SW = {imm, s, b, a}; #1;
      $display("a=%h b=%h s=%b -> digits %h %h %h  LED9=%b | imm=%h PCBranch=%h", a, b, s, b, a, u.y[7:0], LEDR[9], imm, u.pcbranch[15:0]); end
  endtask
  initial begin t(3,5,0,8'h0A); t(3,5,1,8'h01); t(3,5,2,8'hFE); t(9,9,2,8'h80); t(15,15,3,8'h7F); end
endmodule
