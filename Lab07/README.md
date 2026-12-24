# Lab 7 – Pipelined MIPS Processor on FPGA

> We build a 5-stage pipelined MIPS processor piece by piece, test it in simulation, and then run it on the DE2 board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog + GTKWave · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
A pipelined CPU works on 5 instructions at the same time, one in each stage. First we make the small blocks (registers, muxes, ALU, register file, control unit). Then we connect the stages one by one: Fetch, Decode, Execute, Memory, Writeback. After that we add a hazard unit (forwarding, stalls, flushes) so programs run correctly without extra nops. Finally we put the full CPU on the DE2 and step through a program with a button.

## System block diagram
<img src="diagrams/system_block_diagram.png" width="700">

*The final processor, drawn from `top.v`, `mips.v` and `datapath.v`. The orange lines are the forwarding paths. The hazard unit (green) gets register numbers and control bits, and it controls the forwarding muxes, the stalls and the flushes.*

Blocks from ex1–ex4 are used inside the stages. ex5–ex8 add one stage at a time, ex9–ex11 add the hazard unit, ex12 tests it, ex13 runs it on the board.

**Full report:** [PDF](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab7.pdf) · [Word](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab7.docx)

## Exercises

### ex1 – Pipeline registers
Four registers: `flopr`, `flopenr` (enable = stall), `floprc` (clear = flush) and `flopenrc` (both). On the board SW[7:0] = d, SW[8] = en, SW[9] = clear, KEY[1] = one clock, KEY[0] = reset; the HEX pairs show all four outputs.
We checked reset, load AA, stall and flush on the board and they matched the table. Sim: `PASS tb_flops` (this also checks the second load and stall + clear).
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="diagrams/ex1_pipeline_registers.png" width="600">

<img src="evidence/ex1/ex1_02.jpg" width="300">

### ex2 – Mux, adder, sign extend, comparator
Small datapath parts: `mux2`, `mux3`, `adder`, `sl2`, `signext`, `eqcmp`. SW[3:0] = a, SW[7:4] = b, SW[9:8] pick the mux3 output (a, b or a + b) on HEX; LEDR[9] = a == b. HEX7–4 show a branch target PC+4 + (imm << 2).
All 5 table rows were correct on the board. Sim: `PASS tb_mux`, `PASS tb_misc`.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="diagrams/ex2_small_blocks.png" width="600">

<img src="evidence/ex2/ex2_01.jpg" width="300">

### ex3 – ALU and register file
ALU does add, sub, and, or, slt (slt uses the overflow bit, so it is right even when a − b overflows). Register file has 32 regs, `$0` is always 0, and it writes on the falling clock edge. On the board SW[3:0] = a, SW[7:4] = b (signed), SW[9:8] = function, HEX3–0 = result.
Board gave 3+2 = 5, 3−3 = 0, slt(−8,1) = 1, 6 and 3 = 2. Sim: `PASS tb_alu`, `PASS tb_regfile`.
[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="diagrams/ex3_alu.png" width="600">

<img src="evidence/ex3/ex3_01.jpg" width="300">

### ex4 – Control unit
Main decoder + ALU decoder, plus the pipeline registers that carry control signals to later stages. SW[3:0] picks an instruction (add, sub, and, or, slt, lw, sw, beq, addi, j); LEDR show RegWrite, RegDst, ALUSrc, ... and HEX shows ALUOp / ALUControl / opcode / funct.
lw, sub, slt, and, sw were checked on the board (photos); the other five instructions are checked in simulation. Sim: `PASS tb_decoders`, `PASS tb_controller`.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="diagrams/ex4_control_pipeline.png" width="600">

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – Fetch stage
PC register + PC+4 adder + instruction memory. A new instruction comes out every cycle.
Simulation only: all 14 cycles ok, `PASS tb_lab05_fetch`.
[Code](src/ex5)

<img src="diagrams/ex5_to_ex8_datapath.png" width="600">

*The colour shows in which exercise (5 to 8) each part was added.*

### ex6 – Decode stage
Adds the Decode pipeline register, register file read and sign extend. InstrD is just InstrF one cycle later.
Simulation only: `PASS tb_lab06_decode`.
[Code](src/ex6) · [Screenshot of the test](evidence/ex6/Screenshot%202026-12-21%20091750.png)

### ex7 – Execute stage + control
Adds the Execute register, ALU, SrcB mux and RegDst mux, and connects the control unit. Example: `addi $13, $2, -20` gives 12 − 20 = −8 (0xFFFFFFF8).
Simulation only: `PASS tb_lab07_execute`.
[Code](src/ex7)

### ex8 – Memory and Writeback stages
Adds data memory, the Writeback register and the result mux, and closes the loop back to the register file (must use WriteRegW). Now the datapath is complete, but there is no hazard handling yet.
`nohazard.asm` (with nops) → PASS. `forward.asm` → FAIL, as expected (reads an old register value).
For the report the program was also simulated without its 8 nops on the final CPU (`nonops.asm`): 18 cycles, because one load-use stall is left.
[Code](src/ex8) · [nonops.asm](testbench/ex8/nonops.asm)

### ex9 – Forwarding
Hazard unit v1: two 3:1 muxes in front of the ALU take the value from Memory (ALUOutM) or Writeback (ResultW). Memory wins because it is newer.
`forward.asm` → PASS. `loaduse.asm` → FAIL, as expected (a loaded value comes too late to forward).
[Code](src/ex9)

<img src="diagrams/flow_forwarding.png" width="450">

<img src="diagrams/pipe_forwarding.png" width="600">

### ex10 – Load-use stall
If an instruction needs the result of the `lw` right before it, we stall Fetch and Decode for 1 cycle and flush Execute (insert a bubble).
`loaduse.asm` and `forward.asm` → PASS. `mipstest.asm` → FAIL, as expected (no branches yet).
A reordered program without any stall was simulated for the report (`reorder.asm`: 10 instructions, 14 cycles).
[Code](src/ex10) · [reorder.asm](testbench/ex10/reorder.asm)

<img src="diagrams/pipe_load_use.png" width="600">

### ex11 – Branches and jumps (full CPU)
Branch is decided in Decode (equal comparator + forwarding to Decode), with branch stalls and FlushD for taken branch / jump. This is the complete processor.
`tb_hazard` and all 7 programs PASS; book testbench prints "Simulation succeeded" (mipstest: 25 cycles). We also wrote `sum10` (1+…+10 = 55, stored at address 84; 46 instructions in 62 cycles).
[Code](src/ex11)

<img src="diagrams/hazard_unit.png" width="500">

<img src="diagrams/flow_stall_flush.png" width="450">

<img src="diagrams/pipe_branch.png" width="600">

### ex12 – Verification with fault injection
Run all test programs (regression), then break the hazard unit on purpose (faults F1–F10) and see which program catches each bug. Every fault is caught by at least one program, but `mipstest` alone misses five (F1, F2, F4, F5, F9), so one test program is not enough. Our own `t5_mine` catches F2 and F5. Icarus `-Wall`: no warnings (used in place of Verilator).

**New instruction `bne`:** only `maindec.v` and `controller.v` change. `t6_bne` (21 instructions, 35 cycles) and the 8 old programs PASS, and 3 errors in the new logic are all found by `t6_bne`. Simulated and compiled (3,675 LEs), not loaded on the board. [Code](src/ex12_bne) · [t6_bne.asm](testbench/ex12_bne/t6_bne.asm) · [log](simulation/all_logs/bne.log)

<img src="diagrams/bne_decision.png" width="600">

Results: [lab12.log](simulation/all_logs/lab12.log), [lab12_faults.log](simulation/all_logs/lab12_faults.log) (F1–F9; F10 and `t5_mine` are in the script `lab12_faults.ps1` and in the report).
[Code](src/ex12)

<img src="diagrams/flow_fault_injection.png" width="500">

### ex13 – CPU on the DE2 board
The full CPU runs `mipstest` on the board. KEY[0] = reset, KEY[1] = one CPU clock, SW[9] = auto run (~3 Hz). SW[7:5] picks what HEX7–0 show (PC, instruction, ALUOut, a register, memory word, cycle count...), SW[4:0] = register / memory address. LEDs show stall, flush and forward signals; LEDR[9] = done (7 stored at address 84).
Stepping with KEY[1] the PC goes 0004, 0008, … 0030 as expected. The 12 photos show presses 1–7, 9, 10 and 12–14; the two stalls are visible on the LEDs. The flush LED, the done LED and the registers are checked in simulation. Quartus: 3,690 LEs, 2,562 registers, fmax 75.38 MHz. Quartus also gives a hold-time warning, because the CPU clock is generated by logic; it works at step speed, and a clock enable would be the clean solution. Sim: `PASS tb_cpu_board` (26 cycles, done = 1).
[Code](src/ex13) · [Evidence](evidence/ex13)

<img src="diagrams/ex13_board_wrapper.png" width="600">

<img src="evidence/ex13/ex13_01.jpg" width="250"> <img src="evidence/ex13/ex13_06.jpg" width="250"> <img src="evidence/ex13/ex13_12.jpg" width="250">

*The CPU stepping through the program on the DE2.*

## What I learned
- Signals have a stage suffix (InstrD, ALUOutM...). Reading it right is the key to understanding the pipeline.
- The destination register must travel with the instruction (WriteRegE → M → W), or results go to the wrong register.
- Forwarding fixes most data hazards for free; only load-use and some branches need a stall.
- Writing the register file on the falling edge lets Decode read a value in the same cycle it is written.
- One test program is not enough: fault injection showed which bugs each program can catch.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) and Quartus project files |
| [`testbench/`](testbench) | Testbenches and test vectors |
| [`simulation/`](simulation) | Run scripts, simulation logs, test programs |
| [`evidence/`](evidence) | Photos of the kit running, one screenshot of a simulation |
| [`diagrams/`](diagrams) | Block diagrams, flowcharts and pipeline timing (PNG and SVG) |
| [`report/`](report) | Lab report (Word and PDF) |

## How to run
- The scripts were written for one folder with everything inside. So first copy `src/exN/*`, `simulation/exN/*` and `testbench/exN/*` into one folder (for ex1–ex4 the testbench goes next to the design; for ex5–ex13 put it in a `tb/` subfolder), then run `.\run_exN.ps1` in PowerShell.
- The scripts need Icarus Verilog (`iverilog`, `vvp`) and Python (`py`) for `prog/mipsgold.py`. Most `.asm` source programs are not in this repo, but the already-assembled programs and expected results are in `simulation/exN/sim/`.
- Full logs of every exercise: [`simulation/all_logs/`](simulation/all_logs).
- Board (ex1–ex4, ex13): open `lab7_exN.qpf` in Quartus II 9.0, compile, and program the DE2.
