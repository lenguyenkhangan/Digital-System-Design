// imem: instruction memory (64 words, combinational read)
module imem #(parameter MEMFILE = "memfile.dat")
             (input  [5:0]  a,
              output [31:0] rd);
  reg [31:0] RAM [0:63];
  integer i;
  initial begin
    for (i = 0; i < 64; i = i + 1) RAM[i] = 32'h00000000;   // nop (sll $0, $0, 0)
    // Quartus II 9.0 only accepts a string literal here (not the MEMFILE parameter):
    // to run another program, copy its prog.hex over mipstest.hex and recompile.
    $readmemh("mipstest.hex", RAM);
  end
  assign rd = RAM[a];
endmodule
