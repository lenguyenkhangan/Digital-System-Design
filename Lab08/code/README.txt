DSD Lab - Design of a Pipelined RISC-V Processor on an FPGA Kit - code pack
=========================================================================
Run everything (Icarus Verilog, Python 3 and riscv64-unknown-elf binutils needed):
    cd code
    sh run_all.sh            -> must end with "=== summary: 26 PASS, 0 FAIL ==="

src/        final processor of Lecture 13 (top = riscv + imem + dmem)
steps/      intermediate designs of Lab Exercises 7-14 (steps 1-8; step 9 = src/)
tb/         testbenches: unit tests (Labs 1-6), tb_step1..5, tb_top (steps 6-9, Lab 16),
            testbench.v (textbook), tb_board.v and tb_demos.v (FPGA)
tests/      riscvtest.s and variants, t1_forward, t2_lwstall, t3_branch
tests_ext/  t4_bne, t5_call (Lab 18)
tools/      asm.sh, rvgold.py (golden model), step_expect.py, rand_test.py, mutate.py, pad64.py
fpga/       lab_demos.v, cpu_board.v, debug processor, top levels, basys3.xdc, de10lite.qsf/.sdc,
            build_basys3.tcl (Vivado), synth_yosys.sh (Yosys)
ext/        processor extended with bne and jalr
logs/       reference outputs printed in the lab manual
