# Lab 1 – Basic Combinational Logic Circuits on FPGA

Kit: Altera DE2 (Cyclone II EP2C35F672C6) · Quartus II 9.0 · Pin assignment: [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

Implementation of basic combinational logic circuits in FPGA using Verilog. Each exercise is a Quartus project with a top-level module for the DE2 kit.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog/VHDL) and Quartus project files |
| [`testbench/`](testbench) | — (not used in this lab) |
| [`simulation/`](simulation) | — (not used in this lab) |
| [`evidence/`](evidence) | Photos / videos of the kit running |
| [`report/`](report) | Lab report |

## Exercises

| Exercise | Design files | Evidence |
|---|---|---|
| [ex1](src/ex1) | All logic gates (dataflow / behavioral / gate-level) – A = SW1, B = SW0, SW17..16 select model, LEDG6..0 = AND, OR, NOT, NAND, NOR, XOR, XNOR<br>`lab1_ex1.v` | [4 file(s)](evidence/ex1) |
| [ex2](src/ex2) | Half adder – A = SW1, B = SW0, LEDG1 = Sum, LEDG0 = Carry<br>`Lab1_ex2.v` | [4 file(s)](evidence/ex2) |
| [ex3](src/ex3) | Full adder – A = SW2, B = SW1, Cin = SW0, LEDG1 = Sum, LEDG0 = Cout<br>`lab1_ex3.v` | [3 file(s)](evidence/ex3) |
| [ex4](src/ex4) | 4-bit adder – A = SW7..4, B = SW3..0, Cin = SW8, LEDG3..0 = Sum, LEDG4 = Cout<br>`lab1_ex4.v` | [3 file(s)](evidence/ex4) |
| [ex5](src/ex5) | MUX 2:1 – i0 = SW0, i1 = SW1, sel = SW2, y = LEDG0<br>`lab1_ex5.v` | [2 file(s)](evidence/ex5) |
| [ex6](src/ex6) | MUX 4:1 – i0..i3 = SW0..SW3, s1s0 = SW17 SW16, y = LEDG0<br>`lab1_ex6.v` | [4 file(s)](evidence/ex6) |
| [ex7](src/ex7) | MUX 16:1 – D = SW15..0, S1S0 = SW17 SW16, S3S2 = KEY1 KEY0, y = LEDG0<br>`lab1_ex7.v` | [3 file(s)](evidence/ex7) |
