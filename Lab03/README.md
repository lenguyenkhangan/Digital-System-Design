# Lab 3 – Gate-Level Design and Simulation (Homework)

> We build 53 small circuits using only logic gates, from basic gates up to a 4-bit ALU and an accumulator, and check each one in simulation.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0, Icarus Verilog + GTKWave (or ModelSim / EDA Playground) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
This lab is a big homework: 53 exercises and 58 testbenches. Every design is **gate level only**: built-in primitives (`and`, `or`, `nand`, `xor`, `not`, `bufif1`, ...) and instances of my own earlier modules. No `assign`, no `always`. Each exercise reuses modules from the ones before it, so the small parts slowly turn into a 4-bit ALU (C12) and a 4-bit accumulator (G2), which is the core of a tiny CPU. It is simulation only, we did not program the board in this lab.

## Big picture
How the parts build on each other (arrows = "is reused in"):

```mermaid
flowchart LR
  A["Part A<br/>gates, NAND/NOR,<br/>parity, tri-state"]
  B2["B2 full adder"]
  B["Part B<br/>adders, subtractor,<br/>comparator, multipliers"]
  C1["C1/C2 muxes"]
  C12["C12 4-bit ALU"]
  D4["D4 D flip-flop<br/>6 NAND gates"]
  E1["E1 4-bit register"]
  E["Part E<br/>shift regs, counters, LFSR"]
  F["Part F<br/>FSMs: 101 detector,<br/>serial adder"]
  G2["G2 accumulator<br/>acc = acc OP din"]
  A --> B2
  B2 --> B
  B --> C12
  C1 --> C12
  C1 --> E1
  D4 --> E1
  D4 --> E
  D4 --> F
  B2 --> F
  C12 --> G2
  E1 --> G2
```

## Exercises
Each exercise folder has the design in `src/<Ex>/` and its testbench in `testbench/<Ex>/`. The testbench prints a table (with my name and ID) and writes a `.vcd` waveform. We checked every row against the expected table in the report.

### Part A – Logic gates and Boolean functions
| Ex | What it does | Code |
|---|---|---|
| A1 | All basic gates (AND, OR, NAND, NOR, XOR, XNOR) with 3 inputs | [A1](src/A1) |
| A2 | NOT, AND, OR, NOR, XOR made from 2-input NAND only (NAND is universal) | [A2](src/A2) |
| A3 | Same idea with NOR only | [A3](src/A3) |
| A4 | Range detector: z1 = 1 when 3 < N <= 8 or 10 <= N < 15, NAND-NAND form | [A4](src/A4) |
| A5 | Product-of-sums function with NOR gates only | [A5](src/A5) |
| A6 | 3-input majority (z = ab + ac + bc), with gates and as a UDP | [A6](src/A6) |
| A7 | Even parity generator + checker (err = 1 if one bit flipped) | [A7](src/A7) |
| A8 | Tri-state buffers: 2:1 mux on one wire, and a shared bus (Z when no driver, X when two) | [A8](src/A8) |

### Part B – Arithmetic circuits
| Ex | What it does | Code |
|---|---|---|
| B1 | Half adder with 5 NAND gates | [B1](src/B1) |
| B2 | Full adder from two half adders + OR (reused a lot later) | [B2](src/B2) |
| B3 | Full adder with 9 NAND gates | [B3](src/B3) |
| B4 | Half and full subtractor (difference + borrow) | [B4](src/B4) |
| B5 | 4-bit ripple-carry adder, then 8-bit from two 4-bit adders | [B5](src/B5) |
| B6 | 4-bit adder/subtractor: m = 1 does a + ~b + 1, with overflow flag v | [B6](src/B6) |
| B7 | 4-bit carry-lookahead adder (generate/propagate) | [B7](src/B7) |
| B8 | 4-bit magnitude comparator (lt, eq, gt) | [B8](src/B8) |
| B9 | 2 x 2 array multiplier (4 AND + 2 half adders) | [B9](src/B9) |
| B10 | 4 x 4 array multiplier (16 AND + rows of 4-bit adders) | [B10](src/B10) |
| B11 | One-digit BCD adder: if sum > 9, add 6 | [B11](src/B11) |
| B12 | 4-bit incrementer and two's complement negator | [B12](src/B12) |

### Part C – Muxes, decoders, encoders and the ALU
| Ex | What it does | Code |
|---|---|---|
| C1 | 2:1 mux and a 4-bit wide 2:1 mux | [C1](src/C1) |
| C2 | 4:1 mux: AND-OR version and a tree of 2:1 muxes | [C2](src/C2) |
| C3 | 8:1 and 16:1 mux built from smaller muxes | [C3](src/C3) |
| C4 | Boolean function F = Σm(1,2,6,7) with one 4:1 mux | [C4](src/C4) |
| C5 | 1:4 demultiplexer | [C5](src/C5) |
| C6 | Decoders 2:4, 3:8 and 4:16 with enable | [C6](src/C6) |
| C7 | Full adder from a 3:8 decoder + 2 OR gates | [C7](src/C7) |
| C8 | 8:3 encoder and 4:2 priority encoder (with valid bit) | [C8](src/C8) |
| C9 | BCD to 7-segment decoder (active low, for the HEX displays) | [C9](src/C9) |
| C10 | Binary to Gray and Gray to binary (4 bits) | [C10](src/C10) |
| C11 | 4-bit left barrel shifter (2 stages of 2:1 muxes) | [C11](src/C11) |
| C12 | **4-bit ALU**: op 00 AND, 01 OR, 10 ADD, 11 SUB + flags cout, v, zero | [C12](src/C12) |

### Part D – Latches and flip-flops from gates
All gates here have a 1 ns delay (`nand #1`) because a feedback loop with zero delay does not simulate correctly.

| Ex | What it does | Code |
|---|---|---|
| D1 | SR latch with NOR and with NAND (see the forbidden input) | [D1](src/D1) |
| D2 | Gated SR latch and gated D latch (transparent while en = 1) | [D2](src/D2) |
| D3 | Master-slave D flip-flop from two D latches | [D3](src/D3) |
| D4 | 6-NAND edge-triggered D flip-flop with async clear/preset (used in all later parts) | [D4](src/D4) |
| D5 | JK and T flip-flops built from the D flip-flop | [D5](src/D5) |

### Part E – Registers and counters
| Ex | What it does | Code |
|---|---|---|
| E1 | 4-bit register with load enable and clear | [E1](src/E1) |
| E2 | Serial-in parallel-out shift register | [E2](src/E2) |
| E3 | Universal shift register like the 74194 (hold, right, left, load) | [E3](src/E3) |
| E4 | 4-bit ripple counter (you can see the ripple delay in the waveform) | [E4](src/E4) |
| E5 | 4-bit synchronous counter with enable and terminal count | [E5](src/E5) |
| E6 | Mod-8 down counter with JK flip-flops | [E6](src/E6) |
| E7 | BCD counter 0–9 with T flip-flops | [E7](src/E7) |
| E8 | Ring counter (4 states) and Johnson counter (8 states) | [E8](src/E8) |
| E9 | Counter with a custom 16-step sequence (from K-maps) | [E9](src/E9) |
| E10 | 3-bit Gray-code counter (only 1 bit changes per clock) | [E10](src/E10) |
| E11 | 4-bit LFSR (x^4 + x^3 + 1), 15 pseudo-random states | [E11](src/E11) |

### Part F – State machines at gate level
| Ex | What it does | Code |
|---|---|---|
| F1 | Moore detector for "101" (overlapping), 4 states | [F1](src/F1) |
| F2 | Mealy detector for "101", 3 states, output 1 clock earlier than Moore | [F2](src/F2) |
| F3 | Serial adder: 1 full adder + 1 flip-flop that keeps the carry | [F3](src/F3) |

### Part G – Debugging and capstone
#### G1 – Fix the Lab 1 code
The Lab 1 reference code had 9+ bugs: syntax errors, wrong port names, `or g5(Carry, x, y)` instead of `(z, y)`, `case (A | B | Cin)` instead of `{A, B, Cin}`, swapped mux select bits, and a lost LED port. We fixed them in `G1_lab1_fixed.v`. After the fix the full adder matches its truth table and the 4:1 mux picks `in[s]`.
[Code](src/G1) · [Testbench](testbench/G1)

#### G2 – 4-bit accumulator datapath
The ALU (C12) + the register (E1): every clock with en = 1 does `acc <= acc OP din`. Our simulation gives exactly the expected program trace: OR 5 → 5, ADD 7 → 12, SUB 3 → 9, (en = 0) → 9, AND 12 → 8, ADD 8 → 0, ADD 15 → 15, SUB 15 → 0.
[Code](src/G2) · [Testbench](testbench/G2)

```mermaid
flowchart LR
  DIN["din 4-bit"] --> ALU["ALU C12<br/>AND OR ADD SUB"]
  OP["op 2-bit"] --> ALU
  ALU -->|"alu_y"| REG["Register E1<br/>load when en = 1"]
  REG -->|"acc"| ALU
  ALU --> FL["flags: cout, v, zero"]
```

## What I learned
- Any logic function can be built from NAND only or NOR only.
- Building big blocks from small tested modules (half adder → full adder → adder → ALU) saves a lot of time, but a bug in B2 breaks B5, B6, C12 and G2 too, so test early.
- Latches need gate delays in simulation; a flip-flop is edge triggered because the master and slave are never open at the same time.
- Connect module ports **by name** (`.a(x)`): positional connection caused the Lab 1 LED bug.
- Reading waveforms: ripple delay, glitches, Z (nobody drives) and X (two drivers fight).

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) for each exercise A1 … G2 |
| [`testbench/`](testbench) | Testbenches (`tb_<Ex>.v`, some exercises have a/b/c parts) |
| [`simulation/`](simulation) | Run script, compile lists, notes |
| [`evidence/`](evidence) | — (not used in this lab) |
| [`report/`](report) | Lab report ([PDF](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab3.pdf) · [Word](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab3.docx)) and all the code in one [zip](report/LeNguyenKhaNgan_EEEEIU23017_Lab3.zip) |

## How to run
The file each testbench needs (in compile order) is in [`simulation/compile_lists.txt`](simulation/compile_lists.txt). With Icarus Verilog, from the `Lab03` folder, for example B5a:

```sh
iverilog -o tb_B5a.vvp src/B2/B2_fa_from_ha.v src/B5/B5_rca.v testbench/B5/tb_B5a.v
vvp tb_B5a.vvp        # prints the table and writes tb_B5a.vcd
gtkwave tb_B5a.vcd    # look at the waveform
```

Note: `simulation/run.sh` (`./run.sh B5a` or `./run.sh all`) expects the design and testbench of each exercise in one folder (`A1/A1_gates3.v A1/tb_A1.v`), so use the [zip](report/LeNguyenKhaNgan_EEEEIU23017_Lab3.zip) (it has this layout) or the commands above. Two extra testbenches, `tb_D4x.v` (1 ns setup-time experiment) and `tb_G2x.v` (my own 6-instruction program), are for the tasks in the report.
