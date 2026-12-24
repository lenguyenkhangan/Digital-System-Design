# Lab 1 – Basic Combinational Logic Circuits on FPGA

> We write simple logic circuits (gates, adders, MUXes) in Verilog and run them on the DE2 board using switches and LEDs.

**Kit:** Altera DE2 (Cyclone II EP2C35F672C6) · **Tools:** Quartus II 9.0 · Icarus Verilog · **Pins:** [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

## What this lab is about
This is our first lab with Quartus and the DE2 kit. Most circuits are written in three styles: **dataflow** (`assign`), **behavioral** (`always`) and **gate-level** (built-in gates like `and`, `xor`). Exercise 7 is built only from 4:1 MUX modules. Each exercise has a top-level module that connects the circuit to switches (`SW`) as inputs and green LEDs (`LEDG`) as outputs. In every top-level, `LEDR = SW` so the red LEDs just show which switches are ON.

**Report:** [PDF](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab1.pdf) · [Word](report/LeNguyenKhaNgan_EEEEIU23017_ReportLab1.docx)

## System block diagram
Each exercise is its own Quartus project, so only one design is in the FPGA at a time. The exercises go from small to big: ex4 uses 4 copies of the full adder, ex7 uses 5 copies of the 4:1 MUX.

<img src="diagrams/system_block_diagram.png" width="700">

How every exercise is checked, first in simulation, then on the board:

<img src="diagrams/flow_verification.png" width="450">

## Results

| Exercise | Simulation (all input cases) | Logic elements | Board |
|---|---|---|---|
| ex1 – logic gates | 28 checks, 0 errors | 3 | 4 photos, all 4 input cases |
| ex2 – half adder | 16 checks, 0 errors | 2 | 4 photos, all 4 cases |
| ex3 – full adder | 48 checks, 0 errors | 2 | 2 photos + video, all 8 cases |
| ex4 – 4-bit adder | 2,084 checks, 0 errors | 9 | 3 photos (18, 20, 15) |
| ex5 – MUX 2:1 | 32 checks, 0 errors | 1 | 2 photos, sel = 1 |
| ex6 – MUX 4:1 | 320 checks, 0 errors | 2 | 4 photos, all 4 select values |
| ex7 – MUX 16:1 | 2,097,216 checks, 0 errors | 10 | 3 photos (inputs 3, 11, 15) |

The photos show one model per exercise. The other models and all other input cases were checked in simulation.

## Exercises

### ex1 – All logic gates
One circuit gives AND, OR, NOT, NAND, NOR, XOR, XNOR at the same time. A = SW1, B = SW0, LEDG6..0 = AND, OR, NOT, NAND, NOR, XOR, XNOR (NOT uses A only).
SW17..16 picks the model: 00 = dataflow, 01 = behavioral, 1x = gate-level. All three models match the truth table in simulation. The photos are from an earlier top-level that had only the behavioral model, and they match the truth table too.
[Code](src/ex1) · [Evidence](evidence/ex1)

<img src="diagrams/ex1_gates.png" width="420">

<img src="diagrams/ex1_model_select.png" width="600">

<img src="evidence/ex1/ex1_01.jpg" width="300">

### ex2 – Half adder
Adds two bits: Sum = A xor B, Carry = A and B. A = SW1, B = SW0, LEDG1 = Sum, LEDG0 = Carry.
Sum is ON when only one switch is ON, Carry is ON only when both are ON. All 3 models match the truth table.
[Code](src/ex2) · [Evidence](evidence/ex2)

<img src="diagrams/ex2_half_adder.png" width="450">

<img src="evidence/ex2/ex2_01.jpg" width="300">

### ex3 – Full adder
Adds three bits (A + B + Cin). A = SW2, B = SW1, Cin = SW0, LEDG1 = Sum, LEDG0 = Cout.
We wrote 5 models (dataflow, behavioral with `case`, with `if-else`, with expressions, and gate-level). All 5 give the right result for all 8 input cases in simulation. To try another model, change the module name in the top-level.
[Code](src/ex3) · [Evidence](evidence/ex3) · [Video](evidence/ex3/ex3_01.mp4)

<img src="diagrams/ex3_full_adder.png" width="650">

<img src="evidence/ex3/ex3_02.jpg" width="300">

### ex4 – 4-bit ripple carry adder
Four full adders in a chain; the carry "ripples" from one stage to the next. A = SW7..4, B = SW3..0, Cin = SW8, LEDG3..0 = Sum, LEDG4 = Cout.
All three models (gate-level, dataflow `A+B+Cin` and behavioral loop) passed all 512 test cases, and the LEDs showed the correct sum in the 3 photos.
The gate-level model needs 9 logic elements (9.10 ns). The dataflow model needs only 6 (8.18 ns), because Quartus uses the fast carry connection for `+`. The behavioral loop needs 10 (9.42 ns).
[Code](src/ex4) · [Evidence](evidence/ex4)

<img src="diagrams/ex4_ripple_carry_adder.png" width="700">

<img src="evidence/ex4/ex4_01.jpg" width="300">

### ex5 – MUX 2:1
Picks one of two inputs. i0 = SW0, i1 = SW1, sel = SW2, y = LEDG0.
When sel = 0 the LED follows i0, when sel = 1 it follows i1. All 3 models agree in simulation. Both photos have sel = 1.
[Code](src/ex5) · [Evidence](evidence/ex5)

<img src="diagrams/ex5_mux2.png" width="550">

<img src="evidence/ex5/ex5_01.jpg" width="300">

### ex6 – MUX 4:1
Picks one of four inputs. i0..i3 = SW0..SW3, s1 s0 = SW17 SW16, y = LEDG0.
4 models (gate-level, dataflow, behavioral `if-else`, behavioral `case`) all passed 64 test cases, and LEDG0 follows the chosen switch.
[Code](src/ex6) · [Evidence](evidence/ex6)

<img src="diagrams/ex6_mux4.png" width="620">

How the `if-else` model chooses:

<img src="diagrams/flow_mux4_selection.png" width="450">

<img src="evidence/ex6/ex6_01.jpg" width="300">

### ex7 – MUX 16:1
Built from five 4:1 MUXes: four MUXes use S1 S0 to pick from each group of 4, then one last MUX uses S3 S2 to pick the final output.
D = SW15..0, S1 S0 = SW17 SW16, S3 S2 = KEY1 KEY0 (pressed = 1, because KEY is active-low), y = LEDG0. The testbench tries all 1,048,576 input cases. The 3 photos of the kit are also right.
[Code](src/ex7) · [Evidence](evidence/ex7)

<img src="diagrams/ex7_mux16.png" width="650">

<img src="evidence/ex7/ex7_01.jpg" width="300">

## What I learned
- The same circuit can be written in 3 styles (dataflow, behavioral, gate-level) and they all give the same logic result. For the small circuits the hardware size is also the same. For the 4-bit adder it is not: 9 logic elements with gates, 6 with `+`.
- How to make a Quartus project, write a top-level module, assign pins and program the board.
- Bigger circuits can be built from small ones (full adder -> 4-bit adder, MUX 4:1 -> MUX 16:1).
- The DE2 push buttons (KEY) are active-low, so we need `~KEY` to get 1 when pressed.
- A self-checking testbench (count `Errors`) is a fast way to test all input cases before going to the board. It should have its own expected values and also test the top-level.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog) and Quartus project files |
| [`testbench/`](testbench) | Self-checking testbenches `tb_ex1.v` to `tb_ex7.v` |
| [`diagrams/`](diagrams) | Block diagrams, gate schematics and flowcharts (PNG and SVG) |
| [`simulation/`](simulation) | — (empty; the simulation results are in the report) |
| [`evidence/`](evidence) | Photos / videos of the kit running |
| [`report/`](report) | Lab report (PDF and Word) |

## How to run

**Simulation** (Icarus Verilog), from the `testbench/` folder:

```
iverilog -o sim.vvp ../src/ex4/lab1_ex4.v tb_ex4.v
vvp sim.vvp
```

Change the number for another exercise (for ex2 the file is `Lab1_ex2.v`). The log must show `Errors = 0` and `PASS`.

**Board**
1. Open `src/exN/<name>.qpf` in Quartus II 9.0 (e.g. [`src/ex1/lab1_ex1.qpf`](src/ex1/lab1_ex1.qpf)).
2. Pins are already in the `.qsf` file (from the DE2 pin CSV). Click **Start Compilation**.
3. Open **Programmer**, choose USB-Blaster, load the `.sof` file and click **Start**.
4. Flip the switches and watch the green LEDs.
