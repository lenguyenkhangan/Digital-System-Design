DSD Lab - Multicycle MIPS Microprocessor on an FPGA Kit  (code pack of the lab manual)

  src/      design modules (Lecture 12) + datapath stages dp_fetch (Lab 6), dp_rtype (Lab 7), dp_mem (Lab 8a)
  tb/       testbenches of every lab; ctrl_words.vh = control word of every FSM state
  prog/     asm.py golden model; memfile.asm (typical program), rtype.asm, memtest.asm, fpga.asm
            and their assembled folders (memfile.dat, cpu_expected.tv, cpu_regs.tv, cpu_mem.tv)
  fpga/     lab_demos.v (FPGA exercises of Labs 0-5, 9), cpu_board.v + debug CPU (Lab 11),
            debounce.v, hex7seg.v, tops + constraints for Basys 3 (basys3.xdc) and DE10-Lite (de10lite.qsf/.sdc)
  bug/      two injected CPU bugs for Lab 10
  sim/      simulations run here (VCD files appear here)
  logs/     reference outputs printed in the manual

Run:  ./run_lab.sh 7        (one lab)        ./run_lab.sh all      (every lab: 19 testbenches, all PASS)
Needs Icarus Verilog (iverilog, vvp), Python 3; GTKWave for waveforms.
FPGA: copy prog/fpga/memfile.dat (Lab 11) or prog/main/memfile.dat (Lab 5) into the FPGA project.
Pin numbers come from the Basys 3 master XDC and the DE10-Lite user manual - check them for your board revision.
