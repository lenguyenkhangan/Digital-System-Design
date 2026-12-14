`timescale 1ns/1ps
// imem: instruction memory (ROM), 64 words, loaded from a hex file
//   word address = byte address / 4  ->  a = pc[7:2]
//   Quartus II 9.0 needs a string LITERAL in $readmemh (a parameter gives
//   error 10853), so there is one module per program.
module imem_memfile (input  [5:0]  a,
                     output [31:0] rd);
  reg [31:0] RAM [0:63];
  initial $readmemh("memfile.dat", RAM);
  assign rd = RAM[a];
endmodule

module imem_fib (input  [5:0]  a,
                 output [31:0] rd);
  reg [31:0] RAM [0:63];
  initial $readmemh("fib.dat", RAM);
  assign rd = RAM[a];
endmodule
