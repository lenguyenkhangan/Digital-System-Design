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

| Lab | Title | What we did | Report |
|---|---|---|---|
| [Lab01](Lab01) | Basic combinational logic on FPGA | Logic gates, half/full adder, 4-bit adder, MUX 2:1 / 4:1 / 16:1 on the DE2 | [PDF](Lab01/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab1.pdf) · [Word](Lab01/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab1.docx) |
| [Lab02](Lab02) | Arithmetic, display and sequential blocks (Verilog + VHDL) | 7-segment decoder, ALU with flags, latches and flip-flops, counters, shift register / LFSR, mixed Verilog/VHDL | [PDF](Lab02/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab2.pdf) · [Word](Lab02/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab2.docx) |
| [Lab03](Lab03) | Gate-level design and simulation | 53 small exercises: gates, adders, comparators, MUX/decoder/encoder, ALU, latches, counters, FSMs, accumulator | [PDF](Lab03/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab3.pdf) · [Word](Lab03/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab3.docx) |
| [Lab04](Lab04) | Building blocks of the CPU | PC, adder, instruction memory, fetch, sign-extend, register file, ALU, data memory | [PDF](Lab04/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab4.pdf) · [Word](Lab04/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab4.docx) |
| [Lab05](Lab05) | Single-cycle MIPS | Controller + datapath, self-checking testbenches, running on the board, new instructions | [PDF](Lab05/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab5.pdf) · [Word](Lab05/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab5.docx) |
| [Lab06](Lab06) | Multicycle MIPS | Datapath built step by step, controller FSM, FPGA debugging, finding injected bugs | [PDF](Lab06/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab6.pdf) · [Word](Lab06/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab6.docx) |
| [Lab07](Lab07) | Pipelined MIPS | Pipeline stages, forwarding, stalls, hazard unit, fault injection, FPGA demo | [PDF](Lab07/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab7.pdf) · [Word](Lab07/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab7.docx) |
| [Lab08](Lab08) | Pipelined RISC-V | RV32I pipeline built in 9 steps, golden model + random tests + mutation testing, debug processor on the DE2, `bne` / `jalr` added | [PDF](Lab08/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab8.pdf) · [Word](Lab08/report/LeNguyenKhaNgan_EEEEIU23017_ReportLab8.docx) |

Each lab folder has its own README that explains every exercise, with diagrams and photos.

## Midterm project
[**midterm project**](midterm%20project): an asynchronous FIFO that moves data safely between two clocks (50 MHz and 27 MHz), with an APB interface. It was simulated in 9 steps and tested on the DE2 with SignalTap. Files: [report (PDF)](midterm%20project/Report_Midterm_LeNguyenKhaNgan_EEEEIU23017.pdf) · [slides (PDF)](midterm%20project/Presentation_Midterm_LeNguyenKhaNgan_EEEEIU23017.pdf) · [code](midterm%20project/T7_async_fifo)

<a href="midterm%20project/evidence/01_system_block_diagram.png"><img src="midterm%20project/evidence/01_system_block_diagram.png" width="600" alt="System block diagram of the midterm project"></a>

## System block diagrams
Click a picture to see it in full size. The flowcharts and the other diagrams are in the `diagrams/` folder of each lab.

### The final processor: pipelined RISC-V (Lab 8)
<a href="Lab08/diagrams/system_block_diagram.png"><img src="Lab08/diagrams/system_block_diagram.png" width="700" alt="System block diagram of Lab 8"></a>

Data moves down, one stage per clock. The hazard unit on the right controls forwarding (red), stalls and flushes.

### The other labs

| Lab 1: logic gates, adders, MUX | Lab 2: display, ALU, counters |
|:---:|:---:|
| <a href="Lab01/diagrams/system_block_diagram.png"><img src="Lab01/diagrams/system_block_diagram.png" width="400" alt="System block diagram of Lab 1"></a> | <a href="Lab02/diagrams/system_block_diagram.png"><img src="Lab02/diagrams/system_block_diagram.png" width="400" alt="System block diagram of Lab 2"></a> |
| **Lab 4: building blocks of the CPU** | **Lab 5: single-cycle MIPS** |
| <a href="Lab04/diagrams/system_block_diagram.png"><img src="Lab04/diagrams/system_block_diagram.png" width="400" alt="System block diagram of Lab 4"></a> | <a href="Lab05/diagrams/system_block_diagram.png"><img src="Lab05/diagrams/system_block_diagram.png" width="400" alt="System block diagram of Lab 5"></a> |
| **Lab 6: multicycle MIPS** | **Lab 7: pipelined MIPS** |
| <a href="Lab06/diagrams/system_block_diagram.png"><img src="Lab06/diagrams/system_block_diagram.png" width="400" alt="System block diagram of Lab 6"></a> | <a href="Lab07/diagrams/system_block_diagram.png"><img src="Lab07/diagrams/system_block_diagram.png" width="400" alt="System block diagram of Lab 7"></a> |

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
│   ├── diagrams/     # system block diagram, flowcharts, waveforms (.png + .svg; not in Lab 3)
│   └── report/       # lab report (.pdf + .docx)
├── ...
├── Lab08/
│   └── code/         # (Lab 8 only) the full code pack, runnable with one script
└── midterm project/  # asynchronous FIFO: report, slides, code, evidence
```

Build output (`db/`, `incremental_db/`, `*.sof`, `*.rpt`, `*.vvp`, `*.vcd`, ...) is not stored. It is listed in `.gitignore`.

## How to rebuild a design
1. Open the `.qpf` file of an exercise in Quartus II 9.0. The pins are already set in the `.qsf`. If not, import [DE2_pin_assignments_Cyclone_II.csv](DE2_pin_assignments_Cyclone_II.csv).
2. Compile, then program the generated `.sof` to the DE2 with the USB-Blaster.
3. For simulation, see the "How to run" part of each lab's README.
