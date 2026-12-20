# Lab 2 – Arithmetic, Display and Sequential Building Blocks (Verilog + VHDL)

> We move from simple gates to real building blocks: a 7-segment decoder, an ALU, flip-flops, counters, shift registers and a mixed Verilog/VHDL stopwatch.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog, GHDL · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
Lab 1 was only combinational logic. In Lab 2 we add the **clock**. We build six small circuits and test each one on the board using switches, keys, LEDs and the 7-segment displays.
The main rule: every flip-flop runs on the one 50 MHz clock (`CLOCK_50`). Slow things like "count once per second" use a **tick** (clock-enable pulse), not a divided clock.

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

Inside the stopwatch (ex4 / ex6):

```mermaid
flowchart LR
  CLK["CLOCK_50"] --> T["tick_gen<br/>1 Hz or 100 Hz"]
  T -->|"en"| S0["sec ones<br/>0-9"]
  S0 -->|"co"| S1["sec tens<br/>0-5"]
  S1 -->|"co"| M0["min ones<br/>0-9"]
  M0 -->|"co"| M1["min tens<br/>0-5"]
  S0 --> H["hex7seg x4<br/>HEX3-HEX0"]
  S1 --> H
  M0 --> H
  M1 --> H
```

## Exercises

### ex1 – Hex to 7-segment decoder
`hex7seg` turns a 4-bit value (0–F) into the 7 segment signals (active low, 0 = on). HEX3–HEX0 show `SW[15:0]` as four hex digits, HEX7–HEX4 show my student ID `3017`, and `SW17 = 1` blanks HEX3–HEX0.
Result: 0x1234, `AbCd`, 0x0F96 all shown correctly. No latch warning because the `case` has a `default`. Uses 56 LEs.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_01.jpg" width="300">

### ex2 – 4-bit ALU with flags
A = `SW[3:0]`, B = `SW[7:4]`, op = `SW[10:8]` (ADD, SUB, AND, OR, XOR, NOT, SHL, SHR). HEX6 = A, HEX4 = B, HEX2 = op, HEX0 = Y. Flags on `LEDG3..LEDG0` = N V C Z.
Result: every row of the test table matched, e.g. 7 + 1 = 8 with N = V = 1 (signed overflow), 8 − 1 = 7 with V = 1.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="evidence/ex2/ex2_01.jpg" width="300">

### ex3 – Latch vs flip-flop, reset styles, register
`KEY0` is a manual clock (one press = one edge), `KEY1` = reset. `SW0` = D, `SW1` = latch gate, `SW2` = register enable, `SW17..10` = register data.
LEDR0 = latch, LEDR1 = DFF with async reset, LEDR2 = DFF with sync reset, register on LEDR17..10 and HEX1–HEX0.
Result: latch follows SW0 only while SW1 = 1; async reset clears LEDR1 at once, sync reset clears LEDR2 only on the next clock press; register loads `A5` only when SW2 = 1.
[Code](src/ex3) · [Evidence](evidence/ex3)

<img src="evidence/ex3/ex3_01.jpg" width="300">

### ex4 – Tick generator, BCD counters, stopwatch
MM:SS stopwatch on HEX3–HEX0 (ID on HEX7–HEX4). `SW0` = run/stop, `KEY0` = clear, `KEY3` = reset, `SW17` = fast mode (×100). LEDG0 blinks each second.
Result: counts once per second, 01:00 after 60 s, wraps 59:59 → 00:00 in fast mode. Quartus: 149 LEs, 66 registers, Fmax = 230.31 MHz.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – Shift registers: Knight Rider + LFSR
One red LED bounces between LEDR0 and LEDR17; `SW[1:0]` picks the speed (2, 5, 10, 20 steps/s). An 8-bit LFSR (x^8 + x^6 + x^5 + x^4 + 1) runs when `SW2 = 1` and shows on HEX1–HEX0. `KEY1` loads the seed from `SW17..10` (shown on HEX5–HEX4); a zero seed becomes `01`.
Result: sequence `01 02 04 08 11 23 47 8E ...`, never `00`.
[Code](src/ex5) · [Evidence](evidence/ex5)

<img src="evidence/ex5/ex5_01.jpg" width="300">

### ex6 – VHDL counter in a Verilog design
Same stopwatch as ex4, but the four BCD counters are written in VHDL (`bcd_counter_vhd.vhd`) and used from a Verilog top level. Same controls as ex4.
Result: works exactly like ex4, RTL Viewer shows four `bcd_counter_vhd` blocks, and it uses the same 149 LEs / 66 registers – the language does not change the hardware.
[Code](src/ex6) · (no photos for this one)

## What I learned
- A `case` without `default` (or an output not set in every branch) makes Quartus build a latch.
- Latch = transparent while the gate is on; flip-flop changes only on a clock edge. Async reset acts right away, sync reset waits for the clock.
- Make slow events with a tick + one clock, not with a divided clock.
- Write a module once (`hex7seg`, `tick_gen`) and reuse it with parameters.
- Verilog and VHDL can live in one Quartus project and give the same circuit.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog/VHDL) and Quartus project files |
| [`testbench/`](testbench) | Testbenches and test vectors |
| [`simulation/`](simulation) | Run scripts, simulation logs, test programs |
| [`evidence/`](evidence) | Photos / videos of the kit running |
| [`report/`](report) | Lab report |

## How to run
- **Board:** open `src/exN/*.qpf` in Quartus II 9.0 (ex5 = `ex5.qpf`, ex6 = `lab2_ex6.qpf`), compile, then program the `.sof` with USB-Blaster (JTAG).
- **Verilog sim** (see [simulation/run_sim.txt](simulation/run_sim.txt)): `iverilog -g2012 -s tb_lab2 -o sim lab2_ex1.v ... lab2_ex5.v tb_lab2.v` then `vvp sim`. Note: the ex5 file is named `ex5.v` in `src/ex5`.
- **VHDL sim:** `ghdl -a --std=08 bcd_counter_vhd.vhd tb_bcd_vhd.vhd`, `ghdl -e --std=08 tb`, `ghdl -r --std=08 tb`.
