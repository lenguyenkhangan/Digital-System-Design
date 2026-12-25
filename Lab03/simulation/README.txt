NOTE (Organized Structure):
Each exercise folder (A1/ ... G2/) now contains both its design file(s) and testbench file(s) together.
Both run.sh and compile_lists.txt have been updated to match the new folder paths.

DSD Lab 1 Homework - gate-level design and simulation (student files)
=====================================================================
design/   one starter file per exercise (A1 ... G2). Complete every "// TODO" with
          built-in primitives (and, or, nand, nor, xor, xnor, not, buf, bufif0/1)
          and instances of your own modules from earlier exercises. No assign, no always.
          G1_lab1_buggy.v is the Lab 1 code with bugs: save your corrected copy as
          design/G1_lab1_fixed.v.
tb/       one testbench per exercise (58 in total; some exercises have a, b, c parts).
          Put your name and student ID in the $display line before you run it.
run.sh    Icarus Verilog runner:   ./run.sh B5a   or   ./run.sh all
          The output goes to the terminal; the waveform to sim/tb_<id>.vcd (gtkwave).
compile_lists.txt   the files each testbench needs, in compile order
                    (ModelSim / Questa: vlog <files> ; vsim tb_<id> ; add wave * ; run -all;
                     EDA Playground: paste the design files on the right, the testbench on the left).

Checking your work: compare every printed row and the waveform with the expected tables,
logs and waveforms in DSD_Lab1_Homework.docx and tick each row. Later exercises reuse your
earlier modules: if B2 is wrong, B5, B6, C12 and G2 are wrong too - fix errors early.

Extra testbenches for the tasks in the report:
  D4/tb_D4x.v   d changes 1 ns before the clock edge      (./run.sh D4x)
  G2/tb_G2x.v   my own 6-instruction program              (./run.sh G2x)
G1/G1_lab1_buggy.v is the original code with the bugs, so it does not compile.
