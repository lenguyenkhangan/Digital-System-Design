# Lab 4 – Building Blocks of the Single-Cycle Microprocessor

> We build every small block of a MIPS single-cycle CPU (PC, adder, memories, register file, ALU...) one by one and test each on the board.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog (testbenches inside the `.v` files) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
A single-cycle CPU is just ~10 kinds of simple blocks wired together. In this lab I wrote each block as its own Verilog module, checked it with a testbench, then ran it on the kit using switches as inputs and the HEX displays as outputs.
Session 1 (ex1–ex5) is the **fetch path** (PC → instruction memory). Session 2 (ex6–ex10) is the **execute path** (register file → ALU → memory).
Three exercises join blocks together: PC + 4 (ex3), instruction fetch (ex5) and register file + ALU (ex10). In Lab 5 these blocks are reused to build the full CPU.

## Big picture
Where each exercise sits in the CPU datapath:

```mermaid
flowchart LR
    PC["PC register<br/>ex1"] --> IM["Instruction memory<br/>ex4"]
    PC --> ADD["Adder PC + 4<br/>ex2, ex3"]
    ADD -->|"next PC"| PC
    IM -->|"instr"| RF["Register file<br/>ex7"]
    IM -->|"imm 16-bit"| SE["Sign extend + shift<br/>ex6"]
    RF -->|"SrcA"| ALU["ALU<br/>ex8"]
    RF -->|"SrcB"| MX["MUX<br/>ex6"]
    SE --> MX
    MX --> ALU
    ALU --> DM["Data memory<br/>ex9"]
    ALU -->|"result"| RF
    F["ex5 = PC + IM"] -.-> IM
    R["ex10 = RF + ALU"] -.-> ALU
```

## Exercises
Trick used in every top level: the clock stays at 50 MHz, and a key press makes a **one-clock enable pulse** (`key_pulse`), so one press = one step. No slow or gated clock.

### ex1 – PC register
32-bit register with async reset (`flopr`) and a version with clock enable (`flopenr`). SW17–0 is loaded when KEY0 is pressed, KEY1 = reset, HEX7–0 show the value.
Result: after KEY1 it shows `00000000`; KEY0 loads e.g. `0003FFFF` only once per press, even when the key is held.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_02.jpg" width="300">

### ex2 – 32-bit adder
`y = a + b` (carry-out dropped). a = SW15–8 and b = SW7–0 (signed, sign-extended to 32 bits). HEX7–4 = a, b; HEX3–0 = sum (SW17 picks low/high 16 bits).
Result: `0507 000C`, `7F01 0080`, `80FF FF7F` ... all match the table. No photos for this one.
[Code](src/ex2)

### ex3 – PC = PC + 4
PC register + adder that adds 4 (one instruction = 4 bytes). KEY0 steps once (SW17 = 0), SW17 = 1 runs one step per second, KEY1 resets. HEX7–4 = PC, HEX3–0 = PC + 4.
Result: `0000/0004` → `0004/0008` → `0010/0014`; run mode went up by 4 every second.
[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_02.jpg" width="300">

### ex4 – Instruction memory
64 × 32-bit ROM loaded from `lab4_prog.dat` with `$readmemh`. SW5–0 picks the word, HEX7–0 show the instruction.
Result: `20080020`, `20090037`, `01098024`, `AC100004` ... match the program listing.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_02.jpg" width="300">

### ex5 – Instruction fetch
PC + 4 (ex3) connected to the instruction memory (ex4). Same keys as ex3; SW16 = 0 shows the instruction, SW16 = 1 shows the PC.
Result: reset → `20080020`; stepping shows `AC100004` (sw), `12320009` (beq), then `8C110004` (lw), so fetch does not branch yet.
[Code](src/ex5) · [Evidence](evidence/ex5)

<img src="evidence/ex5/ex5_02.jpg" width="300">

### ex6 – MUX, sign extension, shift left 2
`mux2`, `signext` (16 → 32 bits) and `sl2`. SW15–0 = immediate; SW17 = 0 shows SignImm, SW17 = 1 shows SignImm << 2.
Result: `0005` → `00000005` / `00000014`, `8000` → `FFFF8000` (negative numbers get filled with 1s).
[Code](src/ex6) · [Evidence](evidence/ex6)

<img src="evidence/ex6/ex6_02.jpg" width="300">

### ex7 – Register file
32 × 32-bit registers, 2 read ports + 1 write port, R0 is always 0. SW17–13 = register A (write + read), SW12–8 = register B, SW7–0 = data, KEY0 = write. HEX7–4 = R[A], HEX3–0 = R[B].
Result: wrote 07…0B into R1–R5 and read them back; writing to R0 still reads `0000`.
[Code](src/ex7) · [Evidence](evidence/ex7)

<img src="evidence/ex7/ex7_02.jpg" width="300">

### ex8 – ALU
Ops: AND (000), OR (001), ADD (010), SUB (110), SLT (111, signed with overflow fix). SW17–15 = ALU control, a = SW13–7, b = SW6–0 (signed), SW14 shows a/b instead of result, LEDG0 = zero flag.
Result: with a = 8, b = 2: add `0000000A`, sub `00000006`, and `00000000` with LEDG0 on; slt(2, 8) = `00000001`.
[Code](src/ex8) · [Evidence](evidence/ex8)

<img src="evidence/ex8/ex8_02.jpg" width="300">

### ex9 – Data memory
64-word RAM: read is combinational, write happens on the clock edge. SW13–8 = word address, SW7–0 = data, SW17 = write enable, KEY0 = write. HEX7–0 show the word.
Result: compiled fine (691 LEs, 516 registers, 0 memory bits → the RAM is built from flip-flops). No board photos were taken.
[Code](src/ex9)

### ex10 – Register file + ALU (R-type)
Runs R-type instructions by hand: R[rd] = R[rs] op R[rt]. SW17–15 = ALU control, SW14–10 = rd, SW9–5 = rs, SW4–0 = rt. KEY2 loads a constant into R[rd], KEY0 executes. HEX7–4 = R[rd], HEX3–0 = ALU result, LEDG0 = zero.
Result: loaded $t0 = `0020`, $t1 = `0037`, then and/or/add/sub/slt gave `0020`, `0037`, `0057`, `FFE9`, `0001` as expected. (Some photos are upside down.)
[Code](src/ex10) · [Evidence](evidence/ex10)

<img src="evidence/ex10/ex10_04.jpg" width="300">

## What I learned
- Each CPU block is small: a register is one `always @(posedge clk)`, an adder is one `assign`.
- Use a clock enable (one pulse per key press) instead of slowing down or gating the clock.
- PC goes up by 4 because MIPS uses byte addresses; memories use address bits [7:2].
- Memories with a combinational read become flip-flops in Quartus (not RAM blocks), so they use a lot of LEs.
- SLT needs an overflow fix to compare signed numbers correctly.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) and Quartus project files, one folder per exercise |
| [`testbench/`](testbench) | — (testbenches are inside the `.v` files of ex2–ex9) |
| [`simulation/`](simulation) | — (not used in this lab) |
| [`evidence/`](evidence) | Photos of the kit running (none for ex2, ex9) |
| [`report/`](report) | Lab report (PDF) |

## How to run
1. Open `src/exN/*.qpf` in Quartus II 9.0 (top level is already set, e.g. `lab4_ex3`, `lab4_e10_top` for ex10).
2. Compile, then program the `.sof` to the DE2 with the Programmer.
3. ex4/ex5 need `lab4_prog.dat` in the same folder (it already is).
4. Simulation (Icarus): inside `src/ex3` run `iverilog -s tb_pc_inc -o sim lab4_ex3.v && vvp sim` — change the file and `tb_*` name for other exercises (`tb_adder`, `tb_imem`, `tb_fetch`, `tb_signext`, `tb_regfile`, `tb_alu`, `tb_dmem`).
