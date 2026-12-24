# T7 - Asynchronous FIFO and Clock-Domain Crossing with APB Status

Digital System Design, midterm project. International University - VNU HCMC.

| Student | ID |
|---|---|
| Lê Nguyễn Khả Ngân | EEEEIU23017 |
| Nguyễn Hồng Hải Nguyên | EEEEIU22093 |

## System block diagram

<img src="evidence/01_system_block_diagram.png" width="700" alt="System block diagram of the asynchronous FIFO project">

## Flowchart

<img src="evidence/02_flowchart_system.png" width="500" alt="Flowchart of the system">

## On the DE2 board

<img src="evidence/18_board_running.jpg" width="400"> <img src="evidence/19_board_paused.jpg" width="400">

## Contents

| Path | Content |
|---|---|
| [`Report_Midterm_LeNguyenKhaNgan_EEEEIU23017.pdf`](Report_Midterm_LeNguyenKhaNgan_EEEEIU23017.pdf) and [`.docx`](Report_Midterm_LeNguyenKhaNgan_EEEEIU23017.docx) | Technical report |
| [`Presentation_Midterm_LeNguyenKhaNgan_EEEEIU23017.pdf`](Presentation_Midterm_LeNguyenKhaNgan_EEEEIU23017.pdf) | Slides |
| `T7_async_fifo/rtl/` | Verilog design |
| `T7_async_fifo/tb/` | Testbenches, bus tasks and assertions |
| `T7_async_fifo/sim/` | Simulation scripts; `steps.cfg` lists the files of every step |
| `T7_async_fifo/logs/` | Simulation logs (PASS/FAIL), bug hunt, SignalTap check |
| `T7_async_fifo/board/de2/` | Quartus project for the DE2: top level, pins, timing file, bitstream, reports |
| `T7_async_fifo/board/de2_signaltap/` | The same design with SignalTap, and the captured data |
| `T7_async_fifo/board/de2_115/` | Top level, pins and timing file for the DE2-115 |
| `T7_async_fifo/board/de10_lite/` | Top level, pins and timing file for the DE10-Lite |
| `evidence/` | Pictures used in the report |

## Module hierarchy

```
de2_top                     board/de2/de2_top.v     TOP LEVEL
|-- sync_2ff                switches
|-- hex7seg (x8)            displays
`-- fifo_system
    |-- rst_sync (x2)       one reset for each clock
    |-- fifo_demo_rom       demo program
    |-- apb_prog_seq        runs the program
    |-- apb_master
    `-- apb_fifo            registers
        |-- async_fifo (x2) TX and RX
        |   |-- fifo_mem
        |   |-- gray_ptr (x2)
        |   |-- cdc_sync (x2)
        |   `-- gray2bin (x2)
        |-- cdc_sync        settings
        `-- b_worker        clock B
sync_fifo                   separate module (step 7)
```

Parameters of `async_fifo`: `W` data width (16), `AW` address bits (4, so 16 words), `AF_LEVEL` almost full (14), `AE_LEVEL` almost empty (2).

## Simulation (Icarus Verilog 12)

```bash
cd T7_async_fifo/sim
./run_icarus.sh 3                          # one step, 1 to 9
./run_icarus.sh 5 -DSEED=2 -DNWORDS=4000   # random test with another seed
./run_all.sh                               # all steps, logs in ../logs
```

Every step must end with `*** STEP n PASS ***`.

## FPGA (DE2, Cyclone II EP2C35F672C6, Quartus II 9.0)

```bash
cd T7_async_fifo/board/de2
quartus_sh -t create_project.tcl                      # compile
quartus_pgm -m jtag -o "p;t7_async_fifo_de2.sof"      # program the board
```

Put SW17 down, then press KEY0. SW[1:0] selects the operation: 00 pass, 01 add 1, 10 invert, 11 swap bytes. HEX3-0 show the last result and HEX7-4 the number of results.

SignalTap: open `board/de2_signaltap/de2_signaltap.stp` in SignalTap, or see `capture.tcl`.

## Evidence

| File | What it shows | Figure in the report |
|---|---|---|
| `01_system_block_diagram.png` | Block diagram of the whole system | 1 |
| `02_flowchart_system.png` | Flowchart of the system | 5 |
| `03_flowchart_async_fifo.png` | Flowchart of the asynchronous FIFO | 6 |
| `04_waveform_step1.png` | Waveform of step 1: Gray code | 7 |
| `05_waveform_step2.png` | Waveform of step 2: Gray and binary through the synchronizer | 8 |
| `06_waveform_step3.png` | Waveform of step 3: asynchronous FIFO | 9 |
| `07_waveform_step4.png` | Waveform of step 4: APB peripheral | 10 |
| `08_waveform_step6.png` | Waveform of step 6: complete system, pause and resume | 11 |
| `09_waveform_step7.png` | Waveform of step 7: synchronous FIFO | 12 |
| `10_waveform_step8.png` | Waveform of step 8: almost-full and almost-empty | 13 |
| `11_gtkwave_step1.png` | GTKWave screenshot of step 1 | 14 |
| `12_gtkwave_step2.png` | GTKWave screenshot of step 2 | 15 |
| `13_gtkwave_step3.png` | GTKWave screenshot of step 3 | 16 |
| `14_gtkwave_step5.png` | GTKWave screenshot of step 5 | 17 |
| `15_gtkwave_step6.png` | GTKWave screenshot of step 6 | 18 |
| `16_quartus_compile_and_program.png` | Quartus II 9.0: compiled, board programmed | 19 |
| `17_timequest.png` | TimeQuest clock transfers | 20 |
| `18_board_running.jpg` | Photo of the DE2: running | 21 |
| `19_board_paused.jpg` | Photo of the DE2: paused, sw17 up | 21 |
| `20_board_resumed.jpg` | Photo of the DE2: running again | 21 |
| `21_board_reset.jpg` | Photo of the DE2: KEY0 pressed | 21 |
| `22_signaltap_clock50.png` | SignalTap on the DE2, CLOCK_50 side | 22 |
| `23_signaltap_clock27.png` | SignalTap on the DE2, CLOCK_27 side | 23 |
