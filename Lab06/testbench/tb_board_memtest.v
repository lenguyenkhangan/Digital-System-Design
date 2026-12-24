// tb_board_memtest: Lab 6, Exercise 11, task 2 in simulation:
//   program prog/memtest in the memory of cpu_board, RUN mode, then read Mem[80], Mem[84], Mem[88]
module tb_board_memtest;
  parameter MEMFILE = "memfile.dat";                      // copy prog/memtest/memfile.dat here
  reg         clk = 0, rst = 1;
  reg  [2:0]  sel = 4;
  reg  [4:0]  addr = 0;
  wire [31:0] value;
  wire [3:0]  state;
  wire        mw, done, cclk;
  integer     errors = 0;
  cpu_board #(.DIV(2), .DB(2), .MEMFILE(MEMFILE))
            dut (clk, rst, 1'b0, 1'b1, sel, addr, value, state, mw, done, cclk);
  always #5 clk = ~clk;
  task show(input [4:0] a, input [31:0] e);
    begin
      addr = a; #1;
      if (value !== e) begin errors = errors + 1; $display("ERROR Mem[%0d] = %h, expected %h", 4*a, value, e); end
      else $display("ok  Mem[%0d] = %h", 4*a, value);
    end
  endtask
  initial begin
    #200 rst = 0; wait (done); #50;
    show(20, 12); show(21, 7); show(22, 5);
    sel = 5; #1 if (value !== 34) errors = errors + 1;
    $display("cycles = %0d (expected 34), done = %b", value, done);
    $display("board memtest: %0d errors -> %s", errors, errors ? "FAIL" : "PASS");
    $finish;
  end
endmodule
