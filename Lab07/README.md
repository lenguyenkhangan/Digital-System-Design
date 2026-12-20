# Lab 7 – Pipelined MIPS Processor on FPGA

> We build a 5-stage pipelined MIPS processor piece by piece, test it in simulation, and then run it on the DE2 board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog + GTKWave · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
A pipelined CPU works on 5 instructions at the same time, one in each stage. First we make the small blocks (registers, muxes, ALU, register file, control unit). Then we connect the stages one by one: Fetch, Decode, Execute, Memory, Writeback. After that we add a hazard unit (forwarding, stalls, flushes) so programs run correctly without extra nops. Finally we put the full CPU on the DE2 and step through a program with a button.

## Big picture
```mermaid
flowchart LR
    F["Fetch<br/>PC, imem"] --> D["Decode<br/>regfile, control"]
    D --> E["Execute<br/>ALU"]
    E --> M["Memory<br/>dmem"]
    M --> W["Writeback<br/>result mux"]
    W -->|"ResultW"| D
    H["Hazard unit<br/>ex9 - ex11"]
    H -.->|"StallF"| F
    H -.->|"StallD, FlushD"| D
    H -.->|"ForwardAE/BE, FlushE"| E
    M -.->|"ALUOutM"| H
    W -.->|"ResultW"| H
```
*Blocks from ex1–ex4 are used inside the stages. ex5–ex8 add one stage at a time, ex9–ex11 add the hazard unit, ex12 tests it, ex13 runs it on the board.*

## Exercises

### ex1 – Pipeline registers
Four registers: `flopr`, `flopenr` (enable = stall), `floprc` (clear = flush) and `flopenrc` (both). On the board SW[7:0] = d, SW[8] = en, SW[9] = clear, KEY[1] = one clock, KEY[0] = reset; the HEX pairs show all four outputs.
We checked reset, load AA, stall and flush on the board and they matched the table. Sim: `PASS tb_flops`.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_02.jpg" width="300">

### ex2 – Mux, adder, sign extend, comparator
Small datapath parts: `mux2`, `mux3`, `adder`, `sl2`, `signext`, `eqcmp`. SW[3:0] = a, SW[7:4] = b, SW[9:8] pick the mux3 output (a, b or a + b) on HEX; LEDR[9] = a == b. HEX7–4 show a branch target PC+4 + (imm << 2).
All 5 table rows were correct on the board. Sim: `PASS tb_mux`, `PASS tb_misc`.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="evidence/ex2/ex2_01.jpg" width="300">

### ex3 – ALU and register file
ALU does add, sub, and, or, slt (slt uses the overflow bit, so it is right even when a − b overflows). Register file has 32 regs, `$0` is always 0, and it writes on the falling clock edge. On the board SW[3:0] = a, SW[7:4] = b (signed), SW[9:8] = function, HEX3–0 = result.
Board gave 3+2 = 5, 3−3 = 0, slt(−8,1) = 1, 6 and 3 = 2. Sim: `PASS tb_alu`, `PASS tb_regfile`.
[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_01.jpg" width="300">

### ex4 – Control unit
Main decoder + ALU decoder, plus the pipeline registers that carry control signals to later stages. SW[3:0] picks an instruction (add, sub, and, or, slt, lw, sw, beq, addi, j); LEDR show RegWrite, RegDst, ALUSrc, ... and HEX shows ALUOp / ALUControl / opcode / funct.
lw, sub, slt, and, sw were checked on the board. Sim: `PASS tb_decoders`, `PASS tb_controller`.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – Fetch stage
PC register + PC+4 adder + instruction memory. A new instruction comes out every cycle.
Simulation only: all 14 cycles ok, `PASS tb_lab05_fetch`.
[Code](src/ex5)

### ex6 – Decode stage
Adds the Decode pipeline register, register file read and sign extend. InstrD is just InstrF one cycle later.
Simulation only: `PASS tb_lab06_decode`.
[Code](src/ex6)

### ex7 – Execute stage + control
Adds the Execute register, ALU, SrcB mux and RegDst mux, and connects the control unit. Example: `addi $13, $2, -20` gives 12 − 20 = −8 (0xFFFFFFF8).
Simulation only: `PASS tb_lab07_execute`.
[Code](src/ex7)

### ex8 – Memory and Writeback stages
Adds data memory, the Writeback register and the result mux, and closes the loop back to the register file (must use WriteRegW). Now the datapath is complete, but there is no hazard handling yet.
`nohazard.asm` (with nops) → PASS. `forward.asm` → FAIL, as expected (reads an old register value).
[Code](src/ex8)

### ex9 – Forwarding
Hazard unit v1: two 3:1 muxes in front of the ALU take the value from Memory (ALUOutM) or Writeback (ResultW). Memory wins because it is newer.
`forward.asm` → PASS. `loaduse.asm` → FAIL, as expected (a loaded value comes too late to forward).
[Code](src/ex9)

### ex10 – Load-use stall
If an instruction needs the result of the `lw` right before it, we stall Fetch and Decode for 1 cycle and flush Execute (insert a bubble).
`loaduse.asm` and `forward.asm` → PASS. `mipstest.asm` → FAIL, as expected (no branches yet).
[Code](src/ex10)

### ex11 – Branches and jumps (full CPU)
Branch is decided in Decode (equal comparator + forwarding to Decode), with branch stalls and FlushD for taken branch / jump. This is the complete processor.
`tb_hazard` and all 7 programs PASS; book testbench prints "Simulation succeeded" (mipstest: 25 cycles). We also wrote `sum10` (1+…+10 = 55, stored at address 84; 46 instructions in 62 cycles).
[Code](src/ex11)

### ex12 – Verification with fault injection
Run all test programs (regression), then break the hazard unit on purpose (faults F1–F9) and see which program catches each bug. Every fault is caught by at least one program, but `mipstest` alone misses some, so one test program is not enough. Our own `t5_mine` catches F2 and F5. Lint: no warnings.
Results: [lab12.log](simulation/all_logs/lab12.log), [lab12_faults.log](simulation/all_logs/lab12_faults.log).
[Code](src/ex12)

### ex13 – CPU on the DE2 board
The full CPU runs `mipstest` on the board. KEY[0] = reset, KEY[1] = one CPU clock, SW[9] = auto run (~3 Hz). SW[7:5] picks what HEX7–0 show (PC, instruction, ALUOut, a register, memory word, cycle count...), SW[4:0] = register / memory address. LEDs show stall, flush and forward signals; LEDR[9] = done (7 stored at address 84).
Stepping with KEY[1] the PC goes 0004, 0008, … 0030 as expected. Quartus: 3,690 LEs, 2,562 registers. Sim: `PASS tb_cpu_board` (26 cycles, done = 1).
[Code](src/ex13) · [Evidence](evidence/ex13)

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
| [`evidence/`](evidence) | Photos of the kit running |
| [`report/`](report) | Lab report |

## How to run
- The scripts were written for one folder with everything inside. So first copy `src/exN/*`, `simulation/exN/*` and `testbench/exN/*` into one folder (for ex1–ex4 the testbench goes next to the design; for ex5–ex13 put it in a `tb/` subfolder), then run `.\run_exN.ps1` in PowerShell.
- The scripts need Icarus Verilog (`iverilog`, `vvp`) and Python (`py`) for `prog/mipsgold.py`. The `.asm` source programs are not in this repo, but the already-assembled programs and expected results are in `simulation/exN/sim/`.
- Full logs of every exercise: [`simulation/all_logs/`](simulation/all_logs).
- Board (ex1–ex4, ex13): open `lab7_exN.qpf` in Quartus II 9.0, compile, and program the DE2.
