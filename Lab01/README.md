# Lab 1 – Basic Combinational Logic Circuits on FPGA

> We write simple logic circuits (gates, adders, MUXes) in Verilog and run them on the DE2 board using switches and LEDs.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0 (testbench code is in the report) · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
This is our first lab with Quartus and the DE2 kit. Every circuit is written in three styles: **dataflow** (`assign`), **behavioral** (`always`) and **gate-level** (built-in gates like `and`, `xor`). Each exercise has a top-level module that connects the circuit to switches (`SW`) as inputs and green LEDs (`LEDG`) as outputs. In every top-level, `LEDR = SW` so the red LEDs just show which switches are ON.

## Big picture
The exercises go from small to big. Later circuits reuse earlier ones.

```mermaid
flowchart LR
    E1["ex1<br/>All logic gates"] --> E2["ex2<br/>Half adder"]
    E2 --> E3["ex3<br/>Full adder"]
    E3 -->|"4 copies"| E4["ex4<br/>4-bit ripple carry adder"]
    E1 --> E5["ex5<br/>MUX 2:1"]
    E5 --> E6["ex6<br/>MUX 4:1"]
    E6 -->|"5 copies"| E7["ex7<br/>MUX 16:1"]
```

How every exercise is wired on the board:

```mermaid
flowchart LR
    SW["Switches SW / KEY"] --> TOP["Top-level module<br/>lab1_exN"]
    TOP --> M["Circuit<br/>dataflow / behavioral / gate-level"]
    M --> LED["Green LEDs LEDG"]
    SW --> LR["Red LEDs LEDR = SW"]
```

## Exercises

### ex1 – All logic gates
One circuit gives AND, OR, NOT, NAND, NOR, XOR, XNOR at the same time. A = SW1, B = SW0, LEDG6..0 = AND, OR, NOT, NAND, NOR, XOR, XNOR (NOT uses A only).
SW17..16 picks the model: 00 = dataflow, 01 = behavioral, 1x = gate-level. All three models gave the same LEDs and matched the truth table.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="evidence/ex1/ex1_01.jpg" width="300">

### ex2 – Half adder
Adds two bits: Sum = A xor B, Carry = A and B. A = SW1, B = SW0, LEDG1 = Sum, LEDG0 = Carry.
Sum is ON when only one switch is ON, Carry is ON only when both are ON. All 3 models match the truth table.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="evidence/ex2/ex2_01.jpg" width="300">

### ex3 – Full adder
Adds three bits (A + B + Cin). A = SW2, B = SW1, Cin = SW0, LEDG1 = Sum, LEDG0 = Cout.
We wrote 5 models (dataflow, behavioral with `case`, with `if-else`, with expressions, and gate-level). All 5 give the right result for all 8 input cases. To try another model, change the module name in the top-level.
[Code](src/ex3) · [Evidence](evidence/ex3) · [Video](evidence/ex3/ex3_01.mp4)

<img src="evidence/ex3/ex3_02.jpg" width="300">

### ex4 – 4-bit ripple carry adder
Four full adders in a chain; the carry "ripples" from one stage to the next. A = SW7..4, B = SW3..0, Cin = SW8, LEDG3..0 = Sum, LEDG4 = Cout.
Both models (gate-level and dataflow `A+B+Cin`) passed all 512 test cases, and the LEDs showed the correct sum on the kit.
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – MUX 2:1
Picks one of two inputs. i0 = SW0, i1 = SW1, sel = SW2, y = LEDG0.
When sel = 0 the LED follows i0, when sel = 1 it follows i1. All 3 models agree.
[Code](src/ex5) · [Evidence](evidence/ex5)

<img src="evidence/ex5/ex5_01.jpg" width="300">

### ex6 – MUX 4:1
Picks one of four inputs. i0..i3 = SW0..SW3, s1 s0 = SW17 SW16, y = LEDG0.
4 models (gate-level, dataflow, behavioral `if-else`, behavioral `case`) all passed 64 test cases, and LEDG0 follows the chosen switch.
[Code](src/ex6) · [Evidence](evidence/ex6)

<img src="evidence/ex6/ex6_01.jpg" width="300">

### ex7 – MUX 16:1
Built from five 4:1 MUXes: four MUXes use S1 S0 to pick from each group of 4, then one last MUX uses S3 S2 to pick the final output.
D = SW15..0, S1 S0 = SW17 SW16, S3 S2 = KEY1 KEY0 (pressed = 1, because KEY is active-low), y = LEDG0. LEDG0 follows the chosen switch in simulation and on the kit.
[Code](src/ex7) · [Evidence](evidence/ex7)

<img src="evidence/ex7/ex7_01.jpg" width="300">

```mermaid
flowchart LR
    D0["D0..D3"] --> M0["MUX 4:1 M0"]
    D1["D4..D7"] --> M1["MUX 4:1 M1"]
    D2["D8..D11"] --> M2["MUX 4:1 M2"]
    D3["D12..D15"] --> M3["MUX 4:1 M3"]
    S01["S1 S0 = SW17 SW16"] --> M0 & M1 & M2 & M3
    M0 & M1 & M2 & M3 --> M4["MUX 4:1 M4"]
    S23["S3 S2 = KEY1 KEY0"] --> M4
    M4 --> Y["y = LEDG0"]
```

## What I learned
- The same circuit can be written in 3 styles (dataflow, behavioral, gate-level) and they all give the same hardware result.
- How to make a Quartus project, write a top-level module, assign pins and program the board.
- Bigger circuits can be built from small ones (full adder -> 4-bit adder, MUX 4:1 -> MUX 16:1).
- The DE2 push buttons (KEY) are active-low, so we need `~KEY` to get 1 when pressed.
- A self-checking testbench (count `Errors`) is a fast way to test all input cases before going to the board.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) and Quartus project files |
| [`testbench/`](testbench) | — (not used in this lab; testbench code is in the report) |
| [`simulation/`](simulation) | — (not used in this lab) |
| [`evidence/`](evidence) | Photos / videos of the kit running |
| [`report/`](report) | Lab report (PDF) |

## How to run
1. Open `src/exN/<name>.qpf` in Quartus II 9.0 (e.g. [`src/ex1/lab1_ex1.qpf`](src/ex1/lab1_ex1.qpf)).
2. Pins are already in the `.qsf` file (from the DE2 pin CSV). Click **Start Compilation**.
3. Open **Programmer**, choose USB-Blaster, load the `.sof` file and click **Start**.
4. Flip the switches and watch the green LEDs.
