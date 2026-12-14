# Lab 3 – Gate-Level Design and Simulation (Homework)

Kit: Altera DE2 (Cyclone II EP2C35F672C6) · Quartus II 9.0 · Pin assignment: [DE2_pin_assignments_Cyclone_II.csv](../DE2_pin_assignments_Cyclone_II.csv)

53 exercises / 58 testbenches, simulation only (no kit). Groups: **A** gates and Boolean functions, **B** adders, subtractors, comparators, multipliers, **C** multiplexers, decoders, encoders, code converters, ALU, **D** latches and flip-flops from gates, **E** registers, counters, LFSR, **F** state machines, **G** debugging and an accumulator datapath. Run all with `simulation/run.sh` (file lists in `compile_lists.txt`). Waveforms and logs are in the report.

## Folders

| Folder | Content |
|---|---|
| [`src/`](src) | Design files (Verilog/VHDL) and Quartus project files |
| [`testbench/`](testbench) | Testbenches and test vectors |
| [`simulation/`](simulation) | Run scripts, simulation logs, test programs |
| [`evidence/`](evidence) | — (not used in this lab) |
| [`report/`](report) | Lab report |

## Exercises

| Exercise | Design files | Evidence |
|---|---|---|
| [A1](src/A1) | `A1_gates3.v` |  |
| [A2](src/A2) | `A2_nand_universal.v` |  |
| [A3](src/A3) | `A3_nor_universal.v` |  |
| [A4](src/A4) | `A4_range_detect.v` |  |
| [A5](src/A5) | `A5_pos_nor.v` |  |
| [A6](src/A6) | `A6_majority.v` |  |
| [A7](src/A7) | `A7_parity.v` |  |
| [A8](src/A8) | `A8_tristate.v` |  |
| [B1](src/B1) | `B1_ha_nand.v` |  |
| [B10](src/B10) | `B10_mult4x4.v` |  |
| [B11](src/B11) | `B11_bcd_adder.v` |  |
| [B12](src/B12) | `B12_inc_neg.v` |  |
| [B2](src/B2) | `B2_fa_from_ha.v` |  |
| [B3](src/B3) | `B3_fa_nand9.v` |  |
| [B4](src/B4) | `B4_subtractors.v` |  |
| [B5](src/B5) | `B5_rca.v` |  |
| [B6](src/B6) | `B6_addsub4.v` |  |
| [B7](src/B7) | `B7_cla4.v` |  |
| [B8](src/B8) | `B8_comparator.v` |  |
| [B9](src/B9) | `B9_mult2x2.v` |  |
| [C1](src/C1) | `C1_mux2.v` |  |
| [C10](src/C10) | `C10_gray.v` |  |
| [C11](src/C11) | `C11_shifter.v` |  |
| [C12](src/C12) | `C12_alu4.v` |  |
| [C2](src/C2) | `C2_mux4.v` |  |
| [C3](src/C3) | `C3_mux8_16.v` |  |
| [C4](src/C4) | `C4_mux_function.v` |  |
| [C5](src/C5) | `C5_demux4.v` |  |
| [C6](src/C6) | `C6_decoders.v` |  |
| [C7](src/C7) | `C7_fa_decoder.v` |  |
| [C8](src/C8) | `C8_encoders.v` |  |
| [C9](src/C9) | `C9_seg7.v` |  |
| [D1](src/D1) | `D1_sr_latch.v` |  |
| [D2](src/D2) | `D2_gated_latch.v` |  |
| [D3](src/D3) | `D3_dff_ms.v` |  |
| [D4](src/D4) | `D4_dff_6nand.v` |  |
| [D5](src/D5) | `D5_jk_t_ff.v` |  |
| [E1](src/E1) | `E1_reg4.v` |  |
| [E10](src/E10) | `E10_gray_cnt.v` |  |
| [E11](src/E11) | `E11_lfsr4.v` |  |
| [E2](src/E2) | `E2_shift_sipo.v` |  |
| [E3](src/E3) | `E3_univ_shift.v` |  |
| [E4](src/E4) | `E4_ripple_cnt.v` |  |
| [E5](src/E5) | `E5_sync_cnt.v` |  |
| [E6](src/E6) | `E6_down_cnt_jk.v` |  |
| [E7](src/E7) | `E7_bcd_cnt.v` |  |
| [E8](src/E8) | `E8_ring_johnson.v` |  |
| [E9](src/E9) | `E9_seq_counter.v` |  |
| [F1](src/F1) | `F1_moore101.v` |  |
| [F2](src/F2) | `F2_mealy101.v` |  |
| [F3](src/F3) | `F3_serial_adder.v` |  |
| [G1](src/G1) | `G1_lab1_buggy.v`, `G1_lab1_fixed.v` |  |
| [G2](src/G2) | `G2_accumulator.v` |  |
