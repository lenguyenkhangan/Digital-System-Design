# Lab 5 – Single-Cycle MIPS Microprocessor

> We build a small 32-bit MIPS CPU in Verilog, test it block by block in simulation, then run real programs on the DE2 board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog, Python 3 (assembler / golden model) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
The CPU runs one whole instruction in one clock cycle (single-cycle MIPS, from Lecture 9 / Harris & Harris).
It supports 10 instructions: `add sub and or slt addi lw sw beq j`, and in ex6 we add `bne` and `ori`.
We first test every small block alone, then the controller, then the datapath step by step, then the full CPU
with a self-checking testbench that compares every cycle with a Python "golden model" (`mipsasm.py`).
At the end the CPU runs on the board, one instruction per key press.

## System block diagram
<img src="diagrams/system_block_diagram.png" width="700">

*The complete board design `lab8_top`: keys and switches make the clock enable `en`, the `mips` core reads one of two program memories, and the result goes to the 7-segment display and the LEDs.*

### Inside the processor (datapath + controller)
<img src="diagrams/processor_datapath_controller.png" width="800">

*Drawn from `controller.v` and `datapath.v`; all instance and signal names are the names in the code.*

### What happens in one clock cycle, and the next PC
<img src="diagrams/flowchart_one_clock_cycle.png" width="480">

<img src="diagrams/flowchart_next_pc.png" width="600">

<img src="diagrams/next_pc_logic.png" width="600">

*PC logic with the values of the taken `beq` at address 0x20: the next PC is 0x28.*

## Exercises
### ex1 – Building blocks
All small modules in one file: `mux2, adder, sl2, signext, flopr, flopenr, regfile, alu, aludec, maindec, imem, dmem`.
Each has its own unit testbench. All 9 testbenches print PASS (mux2 512 tests, adder 1004 tests, ALU 16 vectors, 0 errors).
The ALU `slt` uses an overflow fix, so it is right even when a - b overflows (for example `0x80000000 < 0x7FFFFFFF`, vector 14 of `alu.tv`).

<img src="diagrams/alu_structure.png" width="600">

[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_01.png" width="400">

### ex2 – The controller
Main decoder (opcode -> RegWrite, RegDst, ALUSrc, Branch, MemWrite, MemtoReg, Jump, ALUOp) and ALU decoder (ALUOp + funct -> ALUControl).
`tb_controller` checks 11 rows of the truth table: 0 errors -> PASS.

<img src="diagrams/controller_structure.png" width="600">

[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="evidence/ex2/ex2_01.png" width="400">

### ex3 – Datapath, step by step (simulation)
We grow the datapath in steps: A = fetch only (PC + imem), B = ALU instructions, C = add `lw/sw`, D = add `beq/j`.
Each step runs its own test program: `prog_b_alu` (11 instr), `prog_c_mem` (11), `prog_d_branch` (46, sums 1..10 = 55) – all 0 errors.

Step A, fetch only:

<img src="diagrams/fetch_unit.png" width="520">

Step B, active path of `add $5, $5, $4`:

<img src="diagrams/path_add.png" width="700">

Step C, active path of `lw $2, 80($0)`:

<img src="diagrams/path_lw.png" width="700">

Step D, active path of a taken `beq`:

<img src="diagrams/path_beq.png" width="700">

[Code](src/mips_single_cycle) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_01.png" width="400">

### ex4 – Complete processor (simulation)
Controller + datapath = `mips`, plus memories in `top`. A manual testbench shows "wrote 7 to address 84" (the classic Lecture 9 test).
The self-checking `tb_top` passes `memfile` (16 instructions) and `fib` (119 instructions, `$s0 = 0x3DB = 987`) with 0 errors.

<img src="diagrams/flowchart_self_checking_testbench.png" width="600">

[Code](src/mips_single_cycle) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_01.png" width="400">

### ex5 – The CPU on the DE2 board
KEY0 = step one instruction, KEY1 = reset, SW17 = run mode (SW16 picks 2 or 50 instr/s), SW12 picks the program (memfile / fib).
SW15-13 choose what HEX7-0 shows (PC, instruction, ALU result, a register, a memory word...). LEDR show the control signals, LEDG0 = PASS.
Result: single-stepping memfile shows PC 00, 04, 08 ... 44. The PASS LED turns on after the last step (checked in simulation). Fib: word 10 = 0x37 (55), word 15 = 0x262 (610), `$s0` = 0x3DB.
Fmax = 52.22 MHz (> 50 MHz). Quartus II 9.0 does not accept a parameter in `$readmemh`, so I made one ROM module per program.
[`tb_board_steps.v`](testbench/tb_board_steps.v) steps through memfile like on the board and compares the PC and the LEDs of all 16 instructions, then checks the Fibonacci results: 88 checks, 0 errors.

<img src="diagrams/flowchart_board_single_step.png" width="600">

[Code](src/ex5_fpga) · [Evidence](evidence/ex5_fpga) (10 photos)

<img src="evidence/ex5_fpga/ex5_fpga_07.jpg" width="260"> <img src="evidence/ex5_fpga/ex5_fpga_02.jpg" width="260"> <img src="evidence/ex5_fpga/ex5_fpga_05.jpg" width="260">

*Left: memfile at its last instruction (PC = 0x44, `sw`). Middle: Fibonacci, memory word 10 = 0x37. Right: `$s0` = 0x3DB.*

### ex6 – Extending the ISA: `bne` and `ori`
New control signals `Bne` and `ZeroExt`, a new immediate unit (`immext`) and ALUOp = 11 for OR. `ori` must zero-extend, so `ori $t0, $0, 0x8001` gives 0x00008001.
`tb_controller_x` PASS; `test_ext` (22 instr), `lab6_prog1`, `lab6_prog2` and the `memfile` regression all pass with 0 errors.
The old CPU fails on `bne` (x control signals at cycle 7), which shows why the change was needed.
This exercise was tested in simulation only, not on the board.

<img src="diagrams/extended_datapath_bne_ori.png" width="700">

[Code](src/ex6_extended_isa) · [Evidence](evidence/ex6)

<img src="evidence/ex6/ex6_01.png" width="400">

## What I learned
- Test every small block first: then bugs in the full CPU can only be in the wiring.
- A self-checking testbench with a golden model finds the exact cycle where things go wrong, much faster than the board.
- On the board, use a clock enable (one pulse per key press), never a button as the clock.
- Register file and data memory writes must also be ANDed with the enable, or one step writes millions of times.
- After adding instructions, always re-run the old tests (regression).

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) and Quartus project files |
| [`diagrams/`](diagrams) | Block diagrams and flowcharts (PNG and SVG) |
| [`testbench/`](testbench) | Testbenches and test vectors (`alu.tv`) |
| [`simulation/`](simulation) | Run scripts, simulation logs (`logs/`), test programs (`prog/`) |
| [`evidence/`](evidence) | Screenshots and photos of the kit running |
| [`report/`](report) | Lab report: [PDF](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab5.pdf), [Word](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab5.docx) |

`src/mips_single_cycle/` is the full processor RTL (+ `board/` top-level), `src/ex5_fpga/` the Quartus project for the board, `src/ex6_extended_isa/` the extended instruction set.

## How to run
- **Board:** open `src/ex5_fpga/lab5_ex5.qpf` in Quartus II 9.0 (top = `lab8_top`), compile, and program the `.sof` with the Programmer. Keep `memfile.dat` and `fib.dat` in the project folder.
- **Simulation:** `simulation/run_exp1.ps1` ... `run_exp4.ps1`, `run_exp6.ps1` (or `sh run_all.sh`) with Icarus Verilog. Note: the scripts use the original lab folder layout (`rtl/`, `tb/`, `prog/`), so put the files back in that layout first. The full-processor tests also need the expected traces (`*_trace.tv`). They and the `.asm` sources are not in this folder; they are in the original lab package. Logs from my run are in `simulation/logs/`.
- **Board steps in simulation:** in `src/ex5_fpga/` run `iverilog -g2005 -o sim *.v ../../testbench/tb_board_steps.v && vvp sim`.
- **New program:** `python mipsasm.py myprog.asm` in `simulation/prog/` makes the `.dat` file and the expected trace.
