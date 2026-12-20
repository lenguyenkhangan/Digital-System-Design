# Lab 5 – Single-Cycle MIPS Microprocessor

> We build a small 32-bit MIPS CPU in Verilog, test it block by block in simulation, then run real programs on the DE2 board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog, Python 3 (assembler / golden model) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
The CPU runs one whole instruction in one clock cycle (single-cycle MIPS, from Lecture 9 / Harris & Harris).
It supports 10 instructions: `add sub and or slt addi lw sw beq j`, and in ex6 we add `bne` and `ori`.
We first test every small block alone, then the controller, then the datapath step by step, then the full CPU
with a self-checking testbench that compares every cycle with a Python "golden model" (`mipsasm.py`).
At the end the CPU runs on the board, one instruction per key press.

## Big picture
```mermaid
flowchart LR
  PC["PC register<br/>(flopenr)"] --> IM["Instruction<br/>memory (imem)"]
  IM -->|"op, funct"| CU["Controller<br/>maindec + aludec"]
  IM -->|"rs, rt, rd"| RF["Register file<br/>32 x 32-bit"]
  IM -->|"imm16"| SE["Sign extend"]
  RF --> ALU["ALU"]
  SE --> ALU
  CU -->|"control signals"| ALU
  ALU -->|"address"| DM["Data memory<br/>(dmem)"]
  DM -->|"ReadData"| RF
  ALU -->|"ALUResult"| RF
  ALU -->|"Zero"| NPC["Next PC logic<br/>PC+4, branch, jump"]
  NPC --> PC
```
*Controller + datapath = `mips`. The board top-level (`lab8_top`) adds the memories, the 7-segment display and the buttons.*

## Exercises
### ex1 – Building blocks
All small modules in one file: `mux2, adder, sl2, signext, flopr, flopenr, regfile, alu, aludec, maindec, imem, dmem`.
Each has its own unit testbench. All 9 testbenches print PASS (mux2 512 tests, adder 1004 tests, ALU 16 vectors, 0 errors).
The ALU `slt` uses an overflow fix, so it is right even for `0x80000000 < 1`.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_01.png" width="400">

### ex2 – The controller
Main decoder (opcode -> RegWrite, RegDst, ALUSrc, Branch, MemWrite, MemtoReg, Jump, ALUOp) and ALU decoder (ALUOp + funct -> ALUControl).
`tb_controller` checks 11 rows of the truth table: 0 errors -> PASS.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="evidence/ex2/ex2_01.png" width="400">

### ex3 – Datapath, step by step (simulation)
We grow the datapath in steps: A = fetch only (PC + imem), B = ALU instructions, C = add `lw/sw`, D = add `beq/j`.
Each step runs its own test program: `prog_b_alu` (11 instr), `prog_c_mem` (11), `prog_d_branch` (46, sums 1..10 = 55) – all 0 errors.
[Code](src/mips_single_cycle) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_01.png" width="400">

### ex4 – Complete processor (simulation)
Controller + datapath = `mips`, plus memories in `top`. A manual testbench shows "wrote 7 to address 84" (the classic Lecture 9 test).
The self-checking `tb_top` passes `memfile` (16 instructions) and `fib` (119 instructions, `$s0 = 0x3DB = 987`) with 0 errors.
[Code](src/mips_single_cycle) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_01.png" width="400">

### ex5 – The CPU on the DE2 board
KEY0 = step one instruction, KEY1 = reset, SW17 = run mode (SW16 picks 2 or 50 instr/s), SW12 picks the program (memfile / fib).
SW15-13 choose what HEX7-0 shows (PC, instruction, ALU result, a register, a memory word...). LEDR show the control signals, LEDG0 = PASS.
Result: single-stepping memfile shows PC 00, 04, 08 ... 44 and the PASS LED turns on. Fib: word 10 = 0x37 (55), word 15 = 0x262 (610), `$s0` = 0x3DB.
Fmax = 52.22 MHz (> 50 MHz). Quartus II 9.0 does not accept a parameter in `$readmemh`, so I made one ROM module per program.
[Code](src/ex5_fpga) · [Evidence](evidence/ex5_fpga) (10 photos)

<img src="evidence/ex5_fpga/ex5_fpga_07.jpg" width="260"> <img src="evidence/ex5_fpga/ex5_fpga_09.jpg" width="260"> <img src="evidence/ex5_fpga/ex5_fpga_10.jpg" width="260">

*Left: memfile at the end (PC = 0x44). Middle/right: Fibonacci results read from memory / `$s0`.*

### ex6 – Extending the ISA: `bne` and `ori`
New control signals `Bne` and `ZeroExt`, a new immediate unit (`immext`) and ALUOp = 11 for OR. `ori` must zero-extend, so `ori $t0, $0, 0x8001` gives 0x00008001.
`tb_controller_x` PASS; `test_ext` (22 instr), `lab6_prog1`, `lab6_prog2` and the `memfile` regression all pass with 0 errors.
The old CPU fails on `bne` (x control signals at cycle 7), which shows why the change was needed.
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
| [`testbench/`](testbench) | Testbenches and test vectors (`alu.tv`) |
| [`simulation/`](simulation) | Run scripts, simulation logs (`logs/`), test programs (`prog/`) |
| [`evidence/`](evidence) | Screenshots and photos of the kit running |
| [`report/`](report) | Lab report (PDF) |

`src/mips_single_cycle/` is the full processor RTL (+ `board/` top-level), `src/ex5_fpga/` the Quartus project for the board, `src/ex6_extended_isa/` the extended instruction set.

## How to run
- **Board:** open `src/ex5_fpga/lab5_ex5.qpf` in Quartus II 9.0 (top = `lab8_top`), compile, and program the `.sof` with the Programmer. Keep `memfile.dat` and `fib.dat` in the project folder.
- **Simulation:** `simulation/run_exp1.ps1` ... `run_exp4.ps1`, `run_exp6.ps1` (or `sh run_all.sh`) with Icarus Verilog. Note: the scripts use the original lab folder layout (`rtl/`, `tb/`, `prog/`), so put the files back in that layout first. Logs from my run are in `simulation/logs/`.
- **New program:** `python mipsasm.py myprog.asm` in `simulation/prog/` makes the `.dat` file and the expected trace.
