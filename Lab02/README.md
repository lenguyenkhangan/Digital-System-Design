# Lab 2 – Arithmetic, Display and Sequential Building Blocks (Verilog + VHDL)

> We move from simple gates to real building blocks: a 7-segment decoder, an ALU, flip-flops, counters, shift registers and a mixed Verilog/VHDL stopwatch.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog 12, ModelSim-Altera 6.4a · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

**Report:** [PDF](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab2.pdf) · [Word](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab2.docx)

## What this lab is about
Lab 1 was only combinational logic. In Lab 2 we add the **clock**. We build six small circuits and test each one on the board using switches, keys, LEDs and the 7-segment displays.
The main rule: every flip-flop runs on the one 50 MHz clock (`CLOCK_50`). Only ex3 uses `KEY0` as a slow clock by hand. Slow things like "count once per second" use a **tick** (clock-enable pulse), not a divided clock.

## System block diagram
The stopwatch of ex4 and ex6. The numbers show what happens when one second is over.

<img src="diagrams/system_block_diagram.png" width="700">

## Big picture
How the exercises reuse each other (`hex7seg` and `tick_gen` show up again and again):

```mermaid
flowchart LR
  E1["ex1<br/>hex7seg decoder"] --> E2["ex2<br/>4-bit ALU + flags"]
  E1 --> E3["ex3<br/>latch, flip-flops, register"]
  E1 --> E4["ex4<br/>tick_gen + BCD counters<br/>MM:SS stopwatch"]
  E4 --> E5["ex5<br/>Knight Rider + LFSR"]
  E4 --> E6["ex6<br/>same stopwatch<br/>with VHDL counters"]
```

## Exercises

### ex1 – Hex to 7-segment decoder
`hex7seg` turns a 4-bit value (0–F) into the 7 segment signals (active low, 0 = on). HEX3–HEX0 show `SW[15:0]` as four hex digits, HEX7–HEX4 show my student ID `3017`, and `SW17 = 1` blanks HEX3–HEX0.
Result: 0x1234, `AbCd`, 0x0F96 all shown correctly. No latch warning because the `case` has a `default`. Uses 56 LEs: 4 × 14 for the switch digits (decoder + blanking), 0 for the constant ID digits.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="diagrams/ex1_block_diagram.png" width="600">

<img src="evidence/ex1/ex1_01.jpg" width="300">

### ex2 – 4-bit ALU with flags
A = `SW[3:0]`, B = `SW[7:4]`, op = `SW[10:8]` (ADD, SUB, AND, OR, XOR, NOT, SHL, SHR). HEX6 = A, HEX4 = B, HEX2 = op, HEX0 = Y. Flags on `LEDG3..LEDG0` = N V C Z.
Result: every row of the test table matched, e.g. 7 + 1 = 8 with N = V = 1 (signed overflow), 8 − 1 = 7 with V = 1.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="diagrams/ex2_alu_block_diagram.png" width="600">

<img src="evidence/ex2/ex2_01.jpg" width="300">

### ex3 – Latch vs flip-flop, reset styles, register
`KEY0` is a manual clock (one press = one edge), `KEY1` = reset. `SW0` = D, `SW1` = latch gate, `SW2` = register enable, `SW17..10` = register data.
LEDR0 = latch, LEDR1 = DFF with async reset, LEDR2 = DFF with sync reset, register on LEDR17..10 and HEX1–HEX0.
Result: latch follows SW0 only while SW1 = 1; async reset clears LEDR1 at once, sync reset clears LEDR2 only on the next clock press (so `KEY1` alone does not clear it); register loads `A5` only when SW2 = 1.
[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="diagrams/ex3_block_diagram.png" width="600">

<img src="evidence/ex3/ex3_01.jpg" width="300">

### ex4 – Tick generator, BCD counters, stopwatch
MM:SS stopwatch on HEX3–HEX0 (ID on HEX7–HEX4). `SW0` = run/stop, `KEY0` = clear, `KEY3` = reset, `SW17` = fast mode (×100). LEDG0 changes at each count (`KEY0` does not clear it, `KEY3` does).
Result: counts once per second, 01:00 after 60 s, wraps 59:59 → 00:00 in fast mode. Quartus: 149 LEs, 66 registers, Fmax = 230.31 MHz (Classic Timing Analyzer, no constraint). With `lab2.sdc` and TimeQuest: 173.67 MHz, still well above 50 MHz.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="diagrams/ex4_flowchart.png" width="600">

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – Shift registers: Knight Rider + LFSR
One red LED bounces between LEDR0 and LEDR17; `SW[1:0]` picks the speed (2, 5, 10, 20 steps/s). An 8-bit LFSR (x^8 + x^6 + x^5 + x^4 + 1) runs when `SW2 = 1` and shows on HEX1–HEX0. `KEY1` loads the seed from `SW17..10` (shown on HEX5–HEX4); a zero seed becomes `01`.
Result: sequence `01 02 04 08 11 23 47 8E ...`, never `00`; it repeats after 255 steps. Quartus: 229 LEs, 118 registers, Fmax = 227.89 MHz (TimeQuest with `lab2.sdc`: 194.97 MHz).
[Code](src/ex5) · [Evidence](evidence/ex5)

<img src="diagrams/ex5_block_diagram.png" width="600">

<img src="diagrams/ex5_knight_rider_states.png" width="500">

<img src="diagrams/ex5_lfsr.png" width="500">

<img src="evidence/ex5/ex5_01.jpg" width="300">

### ex6 – VHDL counter in a Verilog design
Same stopwatch as ex4, but the four BCD counters are written in VHDL (`bcd_counter_vhd.vhd`) and used from a Verilog top level. Same controls as ex4.
Result: works exactly like ex4, RTL Viewer shows four `bcd_counter_vhd` blocks, and it uses the same 149 LEs / 66 registers – the language does not change the hardware.
In simulation the VHDL counters and the Verilog counters are equal for 110 205 clocks. This was tested in two halves, because the simulators here run only one language at a time.
[Code](src/ex6)

<img src="diagrams/ex6_mixed_language.png" width="600">

## What I learned
- A `case` without `default` (or an output not set in every branch) makes Quartus build a latch.
- Latch = transparent while the gate is on; flip-flop changes only on a clock edge. Async reset acts right away, sync reset waits for the clock.
- Make slow events with a tick + one clock, not with a divided clock.
- Write a module once (`hex7seg`, `tick_gen`) and reuse it with parameters.
- Verilog and VHDL can live in one Quartus project and give the same circuit.

## Simulation results

| Testbench | What it checks | Result |
|---|---|---|
| `tb_lab2.v` (supplied) | decoder, all 2048 ALU inputs, storage elements, stopwatch, LFSR, Knight Rider | 0 errors |
| `tb_lab2_board.v` | the board test tables of ex1 – ex5 with the same switches and keys | 3648 checks, 0 errors |
| `tb_ex6_top.v` + `tb_bcd_trace.vhd` | ex6 against ex4, then the real VHDL counters | 0 differences |
| `tb_bcd_vhd.vhd` (supplied) | one VHDL counter | 0 errors |
| `tb_answers.v` | small circuits for the report questions (`answers.v`, simulation only) | 0 errors |

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog/VHDL) and Quartus project files |
| [`diagrams/`](diagrams) | Block diagrams, flowchart and state diagram (PNG and SVG) |
| [`testbench/`](testbench) | Testbenches and the script that prepares the source for simulation |
| [`simulation/`](simulation) | Short notes with the run commands |
| [`evidence/`](evidence) | Photos of the kit running |
| [`report/`](report) | Lab report (Word and PDF) |

## How to run
- **Board:** open `src/exN/*.qpf` in Quartus II 9.0 (ex5 = `ex5.qpf`, ex6 = `lab2_ex6.qpf`), compile, then program the `.sof` with USB-Blaster (JTAG).
- **Verilog sim:** every `src/exN` folder is a complete project with its own copy of `hex7seg` (and `tick_gen`), so the files cannot be compiled together directly. First make one file with each module once. In `testbench/`:

  ```
  python make_single_copy.py ../src lab2_all.v
  iverilog -g2012 -s tb_lab2 -o sim1 lab2_all.v tb_lab2.v
  vvp sim1
  iverilog -g2012 -s tb_lab2_board -o sim2 lab2_all.v tb_lab2_board.v
  vvp sim2
  iverilog -g2012 -s tb_answers -o sim3 lab2_all.v answers.v tb_answers.v
  vvp sim3
  ```

- **Mixed design (ex6):** run part A first, it writes `trace.txt` and `hex.txt`. Part B is VHDL-93 for ModelSim:

  ```
  iverilog -g2012 -s tb_ex6_top -o sim4 lab2_all.v tb_ex6_top.v
  vvp sim4
  vlib work
  vcom -93 ../src/ex6/bcd_counter_vhd.vhd hex7seg.vhd tb_bcd_trace.vhd
  vsim -c -do "run -all; quit -f" tb_bcd_trace
  ```

- **Supplied VHDL testbench** `tb_bcd_vhd.vhd` uses `std.env.finish` (VHDL-2008). In ModelSim 6.4a replace this line by `wait;` and use `run 5 us`. With GHDL (not run here): `ghdl -a --std=08 bcd_counter_vhd.vhd tb_bcd_vhd.vhd`, `ghdl -e --std=08 tb`, `ghdl -r --std=08 tb`.
