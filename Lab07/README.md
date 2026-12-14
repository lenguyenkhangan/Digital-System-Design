# Lab 7 – Pipelined MIPS Processor on FPGA

Kit: Altera DE2 (Cyclone II EP2C35F672C6) · Quartus II 9.0 · Pin assignment: [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

Five-stage pipeline built step by step: building blocks (ex1–ex4), fetch / decode / execute / memory-writeback stages (ex5–ex8), forwarding (ex9), stalls (ex10), complete hazard unit (ex11), fault injection (ex12), FPGA demo (ex13). Each exercise folder is self-contained; run it with `simulation/exN/run_exN.ps1`. `simulation/all_logs/` contains the logs of the full run.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog/VHDL) and Quartus project files |
| [`testbench/`](testbench) | Testbenches and test vectors |
| [`simulation/`](simulation) | Run scripts, simulation logs, test programs |
| [`evidence/`](evidence) | Photos / videos of the kit running |
| [`report/`](report) | Lab report |

## Exercises

| Exercise | Design files | Evidence |
|---|---|---|
| [ex1](src/ex1) | 7 Verilog files | [4 file(s)](evidence/ex1) |
| [ex2](src/ex2) | 8 Verilog files | [5 file(s)](evidence/ex2) |
| [ex3](src/ex3) | `alu.v`, `hex7seg.v`, `lab7_ex3.v`, `regfile.v` | [5 file(s)](evidence/ex3) |
| [ex4](src/ex4) | 7 Verilog files | [5 file(s)](evidence/ex4) |
| [ex5](src/ex5) | `adder.v`, `fetch.v`, `flopr.v`, `imem.v` |  |
| [ex6](src/ex6) | 7 Verilog files |  |
| [ex7](src/ex7) | 12 Verilog files |  |
| [ex8](src/ex8) | 20 Verilog files |  |
| [ex9](src/ex9) | 21 Verilog files |  |
| [ex10](src/ex10) | 21 Verilog files |  |
| [ex11](src/ex11) | 21 Verilog files |  |
| [ex12](src/ex12) | 21 Verilog files |  |
| [ex13](src/ex13) | 24 Verilog files | [12 file(s)](evidence/ex13) |
