# DSD-Lab-Experiments

Digital System Design Laboratory – International University (VNU-HCM), School of Electrical Engineering.

**Student:** Lê Nguyễn Khả Ngân – EEEEIU23017

**Tools:** Verilog / VHDL · Quartus II 9.0 · ModelSim / Icarus Verilog · Altera DE2 kit (Cyclone II EP2C35F672C6)

## Labs

| Lab | Title | Main content |
|---|---|---|
| [Lab01](Lab01) | Basic combinational logic circuits on FPGA | Logic gates, half/full adder, 4-bit adder, multiplexers |
| [Lab02](Lab02) | Arithmetic, display and sequential building blocks (Verilog + VHDL) | 7-segment decoder, ALU with flags, flip-flops, counters, shift register / LFSR, mixed Verilog/VHDL |
| [Lab03](Lab03) | Gate-level design and simulation (homework) | 53 exercises: gates, adders, comparators, MUX/decoder/encoder, ALU, latches, counters, FSM, accumulator |
| [Lab04](Lab04) | Building blocks of the single-cycle CPU | PC, adder, instruction memory, fetch, MUX, sign-extend, register file, ALU, data memory |
| [Lab05](Lab05) | Single-cycle MIPS microprocessor | Controller, datapath, self-checking testbenches, running on the board, ISA extension |
| [Lab06](Lab06) | Multicycle MIPS microprocessor | Incremental datapath, controller FSM, integration, FPGA debug, bug hunting |
| [Lab07](Lab07) | Pipelined MIPS processor | Fetch/decode/execute/mem-wb stages, forwarding, stalls, hazard unit, fault injection, FPGA demo |

## Folder layout

```
DSD-Lab-Experiments/
├── README.md
├── .gitignore
├── DE2_pin_assignments_Cyclone_II.csv   # pin assignment file used by every Quartus project
├── Lab01/
│   ├── README.md
│   ├── src/          # Verilog/VHDL design + Quartus project (.qpf, .qsf), one folder per exercise
│   ├── testbench/    # testbenches and test vectors
│   ├── simulation/   # run scripts, simulation logs, programs (.dat / .lst)
│   ├── evidence/     # photos / videos of the circuit running on the kit, one folder per exercise
│   └── report/       # lab report
├── Lab02/
...
└── Lab07/
```

Build output (`db/`, `incremental_db/`, `*.sof`, `*.rpt`, `*.vvp`, `*.vcd`, ...) is not stored; it is listed in `.gitignore`.
To rebuild a design, open its `.qpf` in Quartus II, compile and program the generated `.sof` to the DE2 kit.
