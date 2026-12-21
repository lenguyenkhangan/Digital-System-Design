# Lab 8 – Pipelined RISC-V Processor on an FPGA Kit

> We build a 5-stage pipelined RISC-V processor step by step, test it hard in simulation, and then run it on the DE2 board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog + GTKWave, Python 3 (golden model) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
This is the same idea as Lab 7 (pipelined processor), but now for **RISC-V (RV32I)** instead of MIPS. The processor follows the Harris & Harris book.
We first make and test the small parts: registers, the extend unit, the ALU, memories, the decoders and the hazard unit (ex0–ex6).
Then we add one pipeline stage at a time (ex7–ex15) until the full processor runs `riscvtest`.
After that we try to break it on purpose (ex16), run it on the board one clock at a time (ex17), and add two new instructions, `bne` and `jalr` (ex18).

The full report, with every question answered, is in [`report/`](report) (a [PDF](report/LeNguyenKhaNgan_EEEEIU23017.pdf) you can read on GitHub, and the .docx).

## Big picture

The processor we end up with (ex15):

```mermaid
flowchart LR
    F["Fetch<br/>PC, imem"] --> D["Decode<br/>regfile, extend,<br/>controller"]
    D --> E["Execute<br/>ALU, branch"]
    E --> M["Memory<br/>dmem"]
    M --> W["Writeback<br/>result mux"]
    W -.->|"write back"| D
    H["Hazard unit"]
    H -.->|"StallF, StallD"| F
    H -.->|"FlushD, FlushE"| D
    M -.->|"forward ALUResultM"| E
    W -.->|"forward ResultW"| E
```

How the exercises build on each other:

```mermaid
flowchart TD
    A["ex0-ex3<br/>board demos:<br/>switches, registers,<br/>extend unit, ALU"] --> B["ex4-ex6<br/>memories, decoders,<br/>hazard unit"]
    B --> C["ex7-ex11<br/>steps 1-5:<br/>Fetch, Decode, Execute, Memory"]
    C --> D["ex12 step 6<br/>Writeback, needs nops"]
    D --> E1["ex13 step 7<br/>+ forwarding"]
    E1 --> E2["ex14 step 8<br/>+ load-use stall"]
    E2 --> E3["ex15 step 9<br/>+ flush = full processor"]
    E3 --> G["ex16<br/>verification and mutants"]
    E3 --> H1["ex17<br/>processor on the DE2"]
    E3 --> I["ex18<br/>add bne and jalr"]
```

## Exercises

### Part 1 – Building blocks (ex0–ex6)

#### ex0 – Getting started
Encode/decode `riscvtest` by hand, plus a first board demo: SW9–0 go to the red LEDs and the value is shown in hex on the 7-segment displays.
[Code](src/ex0) · [Evidence](evidence/ex0)

<img src="evidence/ex0/ex0_board_01.jpg" width="260"> <img src="evidence/ex0/ex0_board_02.jpg" width="260">

*Switches = 0x00A and 0x3FF, the digits follow.*

#### ex1 – Pipeline registers
The four register types of the pipeline (`flopr`, `floprc`, `flopenr`, `flopenrc`) clocked by the STEP button (KEY1). SW7–0 = d, SW8 = enable, SW9 = clear. All four outputs are shown at once on HEX and LEDs, so we can check enable and clear.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_board_01.jpg" width="260"> <img src="evidence/ex1/ex1_board_03.jpg" width="260">

#### ex2 – Extend unit
Picks one of 16 instructions (SW5–2) and an ImmSrc (SW1–0) and shows the 32-bit immediate (ImmExt) on HEX7–0. We checked every row of Table H2.1, e.g. `sw x7,84(x3)` gives `00000054`.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="evidence/ex2/ex2_board_01.jpg" width="260"> <img src="evidence/ex2/ex2_board_03.jpg" width="260">

#### ex3 – ALU as a small calculator
a = SW2–0, b = SW5–3 (signed, −4..3), ALUControl = SW8–6 (add, sub, and, or, slt). Result on HEX3–0, zero flag on LEDR9. Example: 1 − 3 = FFFE, and slt −4 < 1 = 1.
[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_board_01.jpg" width="260"> <img src="evidence/ex3/ex3_board_05.jpg" width="260">

#### ex4 – Register file and memories (simulation)
The register file writes on the **falling** clock edge, so an instruction in Decode can read a value written in the same cycle. We showed this by also trying a posedge version, which fails `tb_regfile` (16 errors).
[Code](src/ex4) · [Testbench](testbench/ex4) · [Evidence](evidence/ex4)

<img src="evidence/ex4/E4_1.png" width="520">

#### ex5 – Main decoder and ALU decoder
`tb_decoders` and `tb_controller` pass. On the board, SW3–0 picks one of 14 instructions and the LEDs show the control signals (RegWrite, ImmSrc, ALUSrc, …), while HEX0 shows ALUControl.
[Code](src/ex5) · [Testbench](testbench/ex5) · [Evidence](evidence/ex5)

#### ex6 – Hazard unit
Forwarding (ForwardAE/BE), load-use stall and flush logic. `tb_hazard` checks the truth table (Table H6.1) and 20 000 random vectors, all with 0 errors.
[Code](src/ex6) · [Testbench](testbench/ex6) · [Evidence](evidence/ex6)

### Part 2 – Building the pipeline step by step (ex7–ex15)

Each step adds one stage or one hazard feature. A Python **golden model** (`rvgold.py`) runs the same program and makes the list of expected register/memory writes. The testbench then compares the processor against that list cycle by cycle.

| Ex | Step | What is added | Result |
|---|---|---|---|
| [ex7](src/ex7) | 1 | Fetch: PC, PC+4, instruction memory | `tb_step1` PASS |
| [ex8](src/ex8) | 2 | Decode register + register file read | `tb_step2` PASS (Table H8.1) |
| [ex9](src/ex9) | 3 | Extend unit + control unit in Decode | `tb_step3` PASS |
| [ex10](src/ex10) | 4 | Execute: ALU, branch target, PCSrcE | `tb_step4` PASS (Table H10.1) |
| [ex11](src/ex11) | 5 | Memory stage: data memory | `tb_step5` PASS |
| [ex12](src/ex12) | 6 | Writeback, no hazard unit | `riscvtest_nops` PASS, plain `riscvtest` FAIL (5 errors) |
| [ex13](src/ex13) | 7 | + forwarding | `riscvtest_fwd`, `t1_forward` PASS; load-use still FAIL |
| [ex14](src/ex14) | 8 | + load-use stall | `t2_lwstall` PASS (5 stalls); taken branch still FAIL |
| [ex15](src/ex15) | 9 | + flush on taken branch/jump | everything PASS |

The nice part is that each failure points straight to the next feature we need:

```mermaid
flowchart LR
    S6["Step 6<br/>no hazard unit"] -->|"FAIL: data hazard"| S7["Step 7<br/>forwarding"]
    S7 -->|"FAIL: load-use"| S8["Step 8<br/>stall"]
    S8 -->|"FAIL: wrong-path<br/>instructions run"| S9["Step 9<br/>flush"]
    S9 -->|"PASS"| OK["riscvtest done<br/>in 25 cycles"]
```

<img src="evidence/ex12/E12_3.png" width="420"> <img src="evidence/ex15/E15_1.png" width="420">

*Left: step 6 fails without nops. Right: the complete processor passes `riscvtest`.*

<img src="evidence/ex15/E15_2.png" width="700">

*Waveform: the taken `beq` sets PCSrcE, FlushD and FlushE, which removes the 2 wrong instructions.*

Evidence for every step: [ex7](evidence/ex7) · [ex8](evidence/ex8) · [ex9](evidence/ex9) · [ex10](evidence/ex10) · [ex11](evidence/ex11) · [ex12](evidence/ex12) · [ex13](evidence/ex13) · [ex14](evidence/ex14) · [ex15](evidence/ex15)

### Part 3 – Testing, board and extension (ex16–ex18)

#### ex16 – Verification: can our tests find bugs?
We ran all unit and system tests plus **200 random programs** checked against the golden model (all PASS, average CPI ≈ 1.11).
Then we put 18 small bugs ("mutants") into the processor on purpose to see if the tests catch them. Unit tests caught 15/18 and system tests 16/18. After adding two new tests (`tb_controller_m13`, `t6_m16`), they caught 16/18 and 17/18.
[Code](src/ex16) · [Testbench](testbench/ex16) · [Evidence](evidence/ex16)

<img src="evidence/ex16/E16_1.png" width="600">

#### ex17 – The processor on the DE2
The processor runs `riscvtest` on the board. KEY1 = STEP (one clock per press), KEY0 = reset, SW17 = run on a slow ~3 Hz clock.
SW7–5 picks what HEX7–0 shows (PC, instruction, ALU result, a register, a memory word, the cycle counter, …) and SW4–0 picks the register/address. The red LEDs show stall, flush and forwarding.
We checked the final values with `tb_board`: x2 = 0x19, x9 = 0x12, Mem[100] = 0x19, done after 27 presses.
[Code](src/ex17) · [Testbench](testbench/ex17) · [Evidence](evidence/ex17)

#### ex18 – New instructions: `bne` and `jalr`
We changed the main decoder, controller and datapath so that `bne` (branch if not equal) and `jalr` (jump to a register, used for function return) work. The new tests `t4_bne`, `t5_call` and `t6_jalr` pass. The old processor fails them, as it should. We also made 4 of our own mutants for the new logic, and the tests caught all 4.
[Code](src/ex18) · [Testbench](testbench/ex18) · [Evidence](evidence/ex18)

<img src="evidence/ex18/E18_2.png" width="600">

## What I learned
- Pipelining makes the processor faster, but it brings **hazards**. Forwarding fixes most data hazards, a 1-cycle stall fixes load-use, and a flush fixes taken branches.
- Building one stage at a time is easier, because each failing test tells you exactly what is missing next.
- A golden model plus random programs finds bugs that hand-written tests miss. Mutation testing shows how good the tests really are.
- On real hardware, a STEP button and a debug display (choose any register or memory word) make debugging much easier.
- Adding an instruction touches the decoder, the controller and the datapath, so you need new tests for each.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) and Quartus projects (`.qpf`, `.qsf`), one folder per exercise |
| [`testbench/`](testbench) | Testbenches (`tb_*.v`), one folder per exercise |
| [`simulation/`](simulation) | Run scripts (`run_exN.ps1`, `show_waves.ps1`), GTKWave setups, logs, test programs, golden model |
| [`evidence/`](evidence) | Board photos (ex0–ex3) and screenshots of simulations and waveforms (ex4–ex18) |
| [`report/`](report) | Lab report (.docx + .pdf) |
| [`code/`](code) | The complete code pack in one place: final processor, all steps, testbenches, tests, tools, FPGA files |

## How to run
- **Everything at once (easiest):** you need Icarus Verilog, Python 3 and the RISC-V binutils. Then run `cd code` and `sh run_all.sh`. It should end with `26 PASS, 0 FAIL`.
- **One exercise:** each `simulation/exN/run_exN.ps1` was written for the original folder, where design files, `tb/` and the script were together. Copy `src/exN/*`, `testbench/exN` (as `tb/`) and `simulation/exN/*` into one folder, then run `.\run_exN.ps1`. Use `.\show_waves.ps1` to open the waveform.
- **On the board (ex0–ex3, ex5, ex17):** open `src/exN/lab8_exN.qpf` in Quartus II 9.0, compile, and program the `.sof` to the DE2. The pins are already in the `.qsf`.
