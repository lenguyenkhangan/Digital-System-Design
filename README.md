# Digital System Design – Lab Experiments

Lab work for **Digital System Design** at International University (VNU-HCM), School of Electrical Engineering.

**Student:** Lê Nguyễn Khả Ngân – EEEEIU23017

**Tools:** Verilog / VHDL · Quartus II 9.0 · ModelSim / Icarus Verilog + GTKWave · Python 3 (golden models) · Altera DE2 kit (Cyclone II EP2C35F672C6)

## The story of this repo
We start with simple logic gates and end with a full **pipelined processor** running on a real FPGA board. Each lab reuses what we built before:

```mermaid
flowchart LR
    L1["Lab 1<br/>logic gates,<br/>adders, MUX"] --> L2["Lab 2<br/>7-seg, ALU,<br/>flip-flops, counters"]
    L2 --> L3["Lab 3<br/>53 gate-level<br/>exercises"]
    L3 --> L4["Lab 4<br/>CPU building blocks"]
    L4 --> L5["Lab 5<br/>single-cycle MIPS"]
    L5 --> L6["Lab 6<br/>multicycle MIPS"]
    L6 --> L7["Lab 7<br/>pipelined MIPS"]
    L7 --> L8["Lab 8<br/>pipelined RISC-V"]
```

- **Labs 1–3:** the basics. Combinational and sequential circuits, first on the board, then many small designs checked in simulation.
- **Labs 4–6:** we build a MIPS processor. First its parts, then a single-cycle version (one instruction per clock), then a multicycle version (an FSM controls each step).
- **Labs 7–8:** the 5-stage pipeline with forwarding, stalls and flushes. Lab 7 is for MIPS, Lab 8 is for RISC-V (with heavy testing and two new instructions).

## Labs

| Lab | Title | What we did |
|---|---|---|
| [Lab01](Lab01) | Basic combinational logic on FPGA | Logic gates, half/full adder, 4-bit adder, MUX 2:1 / 4:1 / 16:1 on the DE2 |
| [Lab02](Lab02) | Arithmetic, display and sequential blocks (Verilog + VHDL) | 7-segment decoder, ALU with flags, latches and flip-flops, counters, shift register / LFSR, mixed Verilog/VHDL |
| [Lab03](Lab03) | Gate-level design and simulation | 53 small exercises: gates, adders, comparators, MUX/decoder/encoder, ALU, latches, counters, FSMs, accumulator |
| [Lab04](Lab04) | Building blocks of the CPU | PC, adder, instruction memory, fetch, sign-extend, register file, ALU, data memory |
| [Lab05](Lab05) | Single-cycle MIPS | Controller + datapath, self-checking testbenches, running on the board, new instructions |
| [Lab06](Lab06) | Multicycle MIPS | Datapath built step by step, controller FSM, FPGA debugging, finding injected bugs |
| [Lab07](Lab07) | Pipelined MIPS | Pipeline stages, forwarding, stalls, hazard unit, fault injection, FPGA demo |
| [Lab08](Lab08) | Pipelined RISC-V | RV32I pipeline built in 9 steps, golden model + random tests + mutation testing, debug processor on the DE2, `bne` / `jalr` added |

Each lab folder has its own README that explains every exercise, with diagrams and photos.

## Some results

<img src="Lab08/evidence/ex3/ex3_board_01.jpg" width="280"> <img src="Lab08/evidence/ex15/E15_1.png" width="420">

*Left: the RISC-V ALU working as a small calculator on the DE2 (Lab 8). Right: the complete pipelined RISC-V passes the `riscvtest` program (Lab 8).*

## Folder layout

```
Digital-System-Design/
├── README.md
├── .gitignore
├── DE2_pin_assignments_Cyclone_II.csv   # pin file used by every Quartus project
├── Lab01/
│   ├── README.md     # what each exercise does + diagrams + photos
│   ├── src/          # Verilog/VHDL design + Quartus project (.qpf, .qsf), one folder per exercise
│   ├── testbench/    # testbenches and test vectors
│   ├── simulation/   # run scripts, logs, test programs
│   ├── evidence/     # photos of the kit / screenshots of simulations, one folder per exercise
│   └── report/       # lab report
├── ...
└── Lab08/
    └── code/         # (Lab 8 only) the full code pack, runnable with one script
```

Build output (`db/`, `incremental_db/`, `*.sof`, `*.rpt`, `*.vvp`, `*.vcd`, ...) is not stored. It is listed in `.gitignore`.

## How to rebuild a design
1. Open the `.qpf` file of an exercise in Quartus II 9.0. The pins are already set in the `.qsf`. If not, import [DE2_pin_assignments_Cyclone_II.csv](DE2_pin_assignments_Cyclone_II.csv).
2. Compile, then program the generated `.sof` to the DE2 with the USB-Blaster.
3. For simulation, see the "How to run" part of each lab's README.
