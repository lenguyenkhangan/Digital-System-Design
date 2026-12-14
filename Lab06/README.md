# Lab 6 – Multicycle MIPS Microprocessor on FPGA

Kit: Altera DE2 (Cyclone II EP2C35F672C6) · Quartus II 9.0 · Pin assignment: [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

Building blocks, incremental datapath, controller FSM, integration, FPGA implementation and debugging.<br>`src/mips_multicycle/` is the processor RTL (`fpga/` debug top-level and display modules, `bug/` the injected-bug versions), `src/exN/` the Quartus project of each experiment. Run with `simulation/run_ex.ps1` / `run_ex12.ps1`; logs in `simulation/logs/` and `simulation/sim/`, ex12 bug-hunt results in `simulation/sim_ex12/`.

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
| [ex0](src/ex0) | `ex0.v` |  |
| [ex1](src/ex1) | `ex1.v` | [4 file(s)](evidence/ex1) |
| [ex2](src/ex2) | `ex2.v` | [4 file(s)](evidence/ex2) |
| [ex3](src/ex3) | `ex3.v` | [4 file(s)](evidence/ex3) |
| [ex4](src/ex4) | `ex4.v` | [4 file(s)](evidence/ex4) |
| [ex5](src/ex5) | `ex5.v` | [4 file(s)](evidence/ex5) |
| [ex6](src/ex6) | `ex6.v` |  |
| [ex7](src/ex7) | `ex7.v` | [4 file(s)](evidence/ex7) |
| [ex8](src/ex8) | `ex8.v` | [4 file(s)](evidence/ex8) |
| [ex9](src/ex9) | `ex9.v` | [6 file(s)](evidence/ex9) |
| [ex10](src/ex10) | `ex10.v` |  |
| [ex11](src/ex11) | `ex11.v` | [4 file(s)](evidence/ex11) |
| [ex12](src/ex12) | `ex12.v` | [4 file(s)](evidence/ex12) |
| [mips_multicycle](src/mips_multicycle) | 19 Verilog files |  |
