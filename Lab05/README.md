# Lab 5 – Single-Cycle MIPS Microprocessor

Kit: Altera DE2 (Cyclone II EP2C35F672C6) · Quartus II 9.0 · Pin assignment: [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

Building blocks, controller, datapath built step by step, self-checking testbenches with a golden model, the processor running on the DE2 kit, extending the instruction set.<br>`src/mips_single_cycle/` is the full processor RTL (+ `board/` top-level), `src/ex5_fpga/` the Quartus project for the board, `src/ex6_extended_isa/` the extended instruction set. Run the testbenches with `simulation/run_exp*.ps1`; logs are in `simulation/logs/`, test programs in `simulation/prog/`.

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
| [ex1](src/ex1) | `ex1.v` | [1 file(s)](evidence/ex1) |
| [ex2](src/ex2) | `ex2.v` | [1 file(s)](evidence/ex2) |
| [ex5_fpga](src/ex5_fpga) | 16 Verilog files | [10 file(s)](evidence/ex5_fpga) |
| [ex6_extended_isa](src/ex6_extended_isa) | `aludec.v`, `controller.v`, `datapath.v`, `immext.v`, `maindec.v`, `mips.v` |  |
| [mips_single_cycle](src/mips_single_cycle) | 17 Verilog files |  |
| ex3 (simulation) | see `testbench/` and `simulation/` | [1 file(s)](evidence/ex3) |
| ex4 (simulation) | see `testbench/` and `simulation/` | [1 file(s)](evidence/ex4) |
| ex6 (simulation) | see `testbench/` and `simulation/` | [1 file(s)](evidence/ex6) |
