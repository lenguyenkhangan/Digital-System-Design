# Lab 6 – Multicycle MIPS Microprocessor on FPGA

> We build a small multicycle MIPS CPU step by step, test every block in simulation, and then run the whole CPU on the DE2 board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog (+ GTKWave) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
This lab has 13 small exercises (ex0–ex12). First we write the basic blocks (mux, register, ALU, register file, memory). Then we grow the datapath one instruction type at a time, build the controller as a Moore FSM, and join everything into one CPU. Every block has a self-checking testbench that prints `PASS`, and most exercises also run on the board with switches, keys, LEDs and 7-segment displays. In ex12 we add a new instruction (`bne`) and do a bug hunt.

## System block diagram
<img src="diagrams/system_block_diagram.png" width="700">

The controller (orange) is a state machine. It tells the datapath in every clock cycle what to do. The memory (green) holds the program and the data. `SW9` chooses between single steps with `KEY1` and a slow clock of about 3 Hz.

## Big picture
The complete datapath, drawn from `datapath.v`:

<img src="diagrams/datapath.png" width="650">

The controller FSM (states S0–S11, plus S12 that we added in ex12 for `bne`):

<img src="diagrams/fsm.png" width="600">

What happens in each cycle of each instruction:

<img src="diagrams/instruction_steps.png" width="650">

## Exercises
Each `exN.v` is one single Quartus file (top-level entity = `exN`). On the board: `KEY[0]` = reset, `KEY[1]` = step clock (one press = one clock edge).

### ex0 – Tools and the board
Warm-up: `SW[9:0]` go straight to `LEDR[9:0]` and also show as a hex number on HEX3–HEX0. Here we learn the flow (simulate → compile → assign pins → program) and the `hex7seg` / `debounce` helpers used in all later exercises.

<img src="diagrams/debounce_flowchart.png" width="400">

[Code](src/ex0)

### ex1 – Mux, sign extend, shift left 2
4-to-1 mux (2-bit): inputs on `SW[7:0]`, select on `SW[9:8]`, output on `LEDR[1:0]` and HEX0. Exhaustive testbenches for mux2/mux3/mux4/signext/sl2 all PASS (e.g. mux4: 262144 tests, 0 errors).
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_01.jpg" width="300">

### ex2 – Registers (flopr, flopenr)
8-bit register with enable: data on `SW[7:0]`, enable on `SW[8]`, clock on `KEY[1]`. Output shows on `LEDR[7:0]` and HEX1–HEX0. With enable = 0 the value holds. Testbenches PASS.
[Code](src/ex2) · [Evidence](evidence/ex2)

### ex3 – ALU and ALU decoder
4-bit signed calculator: `a = SW[3:0]`, `b = SW[7:4]`, op on `SW[9:8]` (add, sub, or, slt). Result on HEX3–HEX0, `Zero` flag on `LEDR[9]`. ALU testbench: 16 vectors, 0 errors.

<img src="diagrams/alu.png" width="550">

[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_01.jpg" width="300">

### ex4 – Register file
32 x 32-bit register file. `SW[4:0]` = address, `SW[9:5]` = data, press `KEY[1]` to write. HEX shows the register we picked. We checked that `$0` always reads 0, even after writing to it.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – Instruction / data memory
One memory for both program and data, loaded with the 18-word test program. `SW[5:0]` = word address, `SW[9]` picks the low or high 16 bits shown on HEX3–HEX0. We browse the program words to check the memory was loaded right.
[Code](src/ex5) · [Evidence](evidence/ex5)

### ex6 – Datapath step 1: fetch
Only PC, memory and IR. `SW[0]` = PCEn, `SW[1]` = IRWrite, `SW[9]` shows IR or PC on HEX7–HEX0. The testbench plays the controller and we see PC go 0, 4, 8... while IR loads each instruction. `tb_dp_fetch` PASS.

<img src="diagrams/datapath_stage1_fetch.png" width="450">

[Code](src/ex6)

### ex7 – Datapath step 2: R-type and addi
Add the register file and ALU to the datapath, with a mini FSM. 8 instructions = 32 key presses. `SW[9:8]` picks PC / IR / ALUOut / a register, FSM state on `LEDR[3:0]`. `tb_dp_rtype`: 32 cycles, 0 errors.

<img src="diagrams/datapath_stage2_rtype.png" width="550">

[Code](src/ex7) · [Evidence](evidence/ex7)

<img src="evidence/ex7/ex7_01.jpg" width="300">

### ex8 – Datapath step 3: lw/sw, beq/j
The full datapath. `SW[7:5]` picks what to show (PC, IR, ALUOut, R[addr], Mem[addr], cycle count, Adr, WriteData), `SW[4:0]` = address, `SW[9]` = auto-run (~3 Hz) instead of stepping. `tb_dp_mem` (34 cycles) and `tb_dp_full` (62 cycles) PASS.

<img src="diagrams/datapath_stage3_lw_sw.png" width="550">

[Code](src/ex8) · [Evidence](evidence/ex8)

<img src="evidence/ex8/ex8_01.jpg" width="300">

### ex9 – Main controller FSM
The FSM alone on the board: opcode on `SW[5:0]`, `KEY[1]` = next state. State shows on HEX3 and `LEDR[3:0]`, control signals on the other LEDs and HEX2–HEX0. The photos show the path of `lw` (S0 to S4). All six paths (lw, sw, R-type, beq, addi, j) are checked in simulation: `tb_maindec` and `tb_controller` PASS.

<img src="diagrams/controller.png" width="550">

[Code](src/ex9) · [Evidence](evidence/ex9)

<img src="evidence/ex9/ex9_01.jpg" width="300">

### ex10 – Complete CPU (simulation)
Controller + datapath + memory = one CPU. It runs the main test program: 16 instructions in 62 cycles (CPI = 3.875). All 12 states and 17 transitions are visited. At the end `$7 = 7` and `Mem[84] = 7`, matching the Python golden model `asm.py`. `tb_top`: 0 errors.

Method to find a bug with the golden model and the monitor:

<img src="diagrams/debug_flowchart.png" width="500">

[Code](src/ex10)

### ex11 – CPU on the board
Same CPU with debug outputs. We step or auto-run the program and watch PC, IR, registers and memory on HEX7–HEX0. Expected at the end: `SW[7:5] = 100`, `SW[4:0] = 10101` shows `Mem[84] = 00000007`. `tb_cpu_board` PASS (done LED = 1).

**Open point:** the step-mode photos are correct, but the run-mode photo `ex11_04.jpg` shows `R[2] = 6`. The simulation gives only 5 or 7. The cause is not proven. The Quartus timing report of ex11 has 201 paths with a hold problem, because the CPU clock is made by logic. A clock enable would be a safer design. So the run mode of ex11 is only partly done; the same CPU gave correct end values in ex8.

[Code](src/ex11) · [Evidence](evidence/ex11)

<img src="evidence/ex11/ex11_01.jpg" width="300">

### ex12 – Project: add `bne`
New instruction `bne` (opcode `000101`) with a new FSM state S12 BNEEX. New test programs `bne` and `ex12_all` PASS; `ex12_all` covers 13/13 states and 19/19 transitions. Then we put 3 bugs in on purpose (wrong PC enable, wrong next state, wrong ALUOp) – the `bne` program caught all 3, `ex12_all` missed the ALUOp bug although its coverage is 100 %, and the old `main` program caught none.

<img src="diagrams/pcen_bne.png" width="400">

[Code](src/ex12) · [Evidence](evidence/ex12)

<img src="evidence/ex12/ex12_01.jpg" width="300">

## What I learned
- Test each small block first, then build up. Bugs are much easier to find this way.
- A multicycle CPU reuses one ALU and one memory over several clock cycles, and the FSM tells each part what to do in each cycle.
- A golden model (`asm.py`) plus a self-checking testbench is faster than reading waveforms by hand.
- Old tests do not check new features: our `main` program missed every `bne` bug, so new code needs new tests. Coverage of 100 % is also not enough if the test data is too simple.
- On the board, a step button plus a "show anything" mux on the 7-seg displays makes debugging hardware possible.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog/VHDL) and Quartus project files |
| [`testbench/`](testbench) | Testbenches and test vectors |
| [`diagrams/`](diagrams) | Block diagrams and flowcharts (PNG and SVG) |
| [`simulation/`](simulation) | Run scripts, simulation logs, test programs |
| [`evidence/`](evidence) | Photos / videos of the kit running |
| [`report/`](report) | Lab report: [PDF](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab6.pdf), [Word](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab6.docx) |

`src/mips_multicycle/` is the processor RTL (`fpga/` = debug top-level and display modules, `bug/` = injected-bug versions), `src/exN/` = the Quartus project of each exercise. Logs are in `simulation/logs/` and `simulation/sim/`; ex12 bug-hunt results are in `simulation/sim_ex12/`.

## How to run
- **Board:** open `src/exN/exN.qpf` in Quartus II 9.0, compile, then program `exN.sof` to the DE2 with the Programmer (USB-Blaster).
- **Simulation:** `simulation/run_ex.ps1 <N>` runs the testbenches of exercise N (1–11), `simulation/run_ex12.ps1 all` runs ex12 lint + sim + bug hunt. Needs Icarus Verilog and Python 3.
- **Board files in simulation:** `testbench/tb_board.v` was added for the report. It presses the keys, moves the switches and reads the digits of the real `exN.v` (13 exercises, 128 checks, 0 errors). Example, from this folder:
  ```
  iverilog -g2005 -DTOP=ex8 -DEX=8 -s tb_board -o t.vvp testbench/tb_board.v src/ex8/ex8.v
  vvp -n t.vvp
  ```
  For ex11 and ex12 add `-DCPU_BOARD`. `tb_board_memtest.v` runs the `memtest` program on `cpu_board`, and `sum.asm` is a second test program for ex10.
- Note: the scripts use the original code-pack folder names (`src/`, `tb/`, `fpga/`) and some local paths, so you may need to fix the paths in the script first.
