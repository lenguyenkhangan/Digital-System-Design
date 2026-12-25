#!/bin/sh
# usage: ./run.sh B5a      (compiles the design files of one exercise with its testbench, runs it, writes tb_<id>.vcd)
#        ./run.sh all      (runs every exercise)
# needs Icarus Verilog (iverilog, vvp); view the waveform with gtkwave tb_<id>.vcd
cd "$(dirname "$0")"
mkdir -p sim
run() {
  case $1 in
    A1) F="A1/A1_gates3.v A1/tb_A1.v" ;;
    A2) F="A2/A2_nand_universal.v A2/tb_A2.v" ;;
    A3) F="A3/A3_nor_universal.v A3/tb_A3.v" ;;
    A4) F="A4/A4_range_detect.v A4/tb_A4.v" ;;
    A5) F="A5/A5_pos_nor.v A5/tb_A5.v" ;;
    A6) F="A6/A6_majority.v A6/tb_A6.v" ;;
    A7) F="A7/A7_parity.v A7/tb_A7.v" ;;
    A8) F="A8/A8_tristate.v A8/tb_A8.v" ;;
    B1) F="B1/B1_ha_nand.v B1/tb_B1.v" ;;
    B2) F="B2/B2_fa_from_ha.v B2/tb_B2.v" ;;
    B3) F="B3/B3_fa_nand9.v B3/tb_B3.v" ;;
    B4) F="B4/B4_subtractors.v B4/tb_B4.v" ;;
    B5a) F="B2/B2_fa_from_ha.v B5/B5_rca.v B5/tb_B5a.v" ;;
    B5b) F="B2/B2_fa_from_ha.v B5/B5_rca.v B5/tb_B5b.v" ;;
    B6) F="B2/B2_fa_from_ha.v B6/B6_addsub4.v B6/tb_B6.v" ;;
    B7) F="B7/B7_cla4.v B7/tb_B7.v" ;;
    B8) F="B8/B8_comparator.v B8/tb_B8.v" ;;
    B9) F="B2/B2_fa_from_ha.v B9/B9_mult2x2.v B9/tb_B9.v" ;;
    B10) F="B2/B2_fa_from_ha.v B5/B5_rca.v B10/B10_mult4x4.v B10/tb_B10.v" ;;
    B11) F="B2/B2_fa_from_ha.v B5/B5_rca.v B11/B11_bcd_adder.v B11/tb_B11.v" ;;
    B12) F="B2/B2_fa_from_ha.v B12/B12_inc_neg.v B12/tb_B12.v" ;;
    C1) F="C1/C1_mux2.v C1/tb_C1.v" ;;
    C2) F="C1/C1_mux2.v C2/C2_mux4.v C2/tb_C2.v" ;;
    C3a) F="C1/C1_mux2.v C2/C2_mux4.v C3/C3_mux8_16.v C3/tb_C3a.v" ;;
    C3b) F="C1/C1_mux2.v C2/C2_mux4.v C3/C3_mux8_16.v C3/tb_C3b.v" ;;
    C4) F="C1/C1_mux2.v C2/C2_mux4.v C4/C4_mux_function.v C4/tb_C4.v" ;;
    C5) F="C5/C5_demux4.v C5/tb_C5.v" ;;
    C6a) F="C6/C6_decoders.v C6/tb_C6a.v" ;;
    C6b) F="C6/C6_decoders.v C6/tb_C6b.v" ;;
    C6c) F="C6/C6_decoders.v C6/tb_C6c.v" ;;
    C7) F="C6/C6_decoders.v C7/C7_fa_decoder.v C7/tb_C7.v" ;;
    C8a) F="C8/C8_encoders.v C8/tb_C8a.v" ;;
    C8b) F="C8/C8_encoders.v C8/tb_C8b.v" ;;
    C9) F="C9/C9_seg7.v C9/tb_C9.v" ;;
    C10) F="C10/C10_gray.v C10/tb_C10.v" ;;
    C11) F="C1/C1_mux2.v C11/C11_shifter.v C11/tb_C11.v" ;;
    C12) F="B2/B2_fa_from_ha.v B6/B6_addsub4.v C1/C1_mux2.v C2/C2_mux4.v C12/C12_alu4.v C12/tb_C12.v" ;;
    D1) F="D1/D1_sr_latch.v D1/tb_D1.v" ;;
    D2) F="D1/D1_sr_latch.v D2/D2_gated_latch.v D2/tb_D2.v" ;;
    D3) F="D1/D1_sr_latch.v D2/D2_gated_latch.v D3/D3_dff_ms.v D3/tb_D3.v" ;;
    D4) F="D4/D4_dff_6nand.v D4/tb_D4.v" ;;
    D4x) F="D4/D4_dff_6nand.v D4/tb_D4x.v" ;;
    D5) F="D4/D4_dff_6nand.v D5/D5_jk_t_ff.v D5/tb_D5.v" ;;
    E1) F="C1/C1_mux2.v D4/D4_dff_6nand.v E1/E1_reg4.v E1/tb_E1.v" ;;
    E2) F="D4/D4_dff_6nand.v E2/E2_shift_sipo.v E2/tb_E2.v" ;;
    E3) F="C1/C1_mux2.v C2/C2_mux4.v D4/D4_dff_6nand.v E3/E3_univ_shift.v E3/tb_E3.v" ;;
    E4) F="D4/D4_dff_6nand.v E4/E4_ripple_cnt.v E4/tb_E4.v" ;;
    E5) F="D4/D4_dff_6nand.v D5/D5_jk_t_ff.v E5/E5_sync_cnt.v E5/tb_E5.v" ;;
    E6) F="D4/D4_dff_6nand.v D5/D5_jk_t_ff.v E6/E6_down_cnt_jk.v E6/tb_E6.v" ;;
    E7) F="D4/D4_dff_6nand.v D5/D5_jk_t_ff.v E7/E7_bcd_cnt.v E7/tb_E7.v" ;;
    E8) F="D4/D4_dff_6nand.v E8/E8_ring_johnson.v E8/tb_E8.v" ;;
    E9) F="D4/D4_dff_6nand.v E9/E9_seq_counter.v E9/tb_E9.v" ;;
    E10) F="D4/D4_dff_6nand.v E10/E10_gray_cnt.v E10/tb_E10.v" ;;
    E11) F="D4/D4_dff_6nand.v E11/E11_lfsr4.v E11/tb_E11.v" ;;
    F1) F="D4/D4_dff_6nand.v F1/F1_moore101.v F1/tb_F1.v" ;;
    F2) F="D4/D4_dff_6nand.v F2/F2_mealy101.v F2/tb_F2.v" ;;
    F3) F="B2/B2_fa_from_ha.v D4/D4_dff_6nand.v F3/F3_serial_adder.v F3/tb_F3.v" ;;
    G1) [ -f G1/G1_lab1_fixed.v ] || { echo "G1: first write G1/G1_lab1_fixed.v (the corrected copy of G1_lab1_buggy.v)"; return 0; }; F="G1/G1_lab1_fixed.v G1/tb_G1.v" ;;
    G2) F="B2/B2_fa_from_ha.v B6/B6_addsub4.v C1/C1_mux2.v C2/C2_mux4.v C12/C12_alu4.v D4/D4_dff_6nand.v E1/E1_reg4.v G2/G2_accumulator.v G2/tb_G2.v" ;;
    G2x) F="B2/B2_fa_from_ha.v B6/B6_addsub4.v C1/C1_mux2.v C2/C2_mux4.v C12/C12_alu4.v D4/D4_dff_6nand.v E1/E1_reg4.v G2/G2_accumulator.v G2/tb_G2x.v" ;;
    *) echo "unknown exercise $1"; exit 1 ;;
  esac
  iverilog -g2005 -o sim/$1.vvp $F && (cd sim && vvp -n $1.vvp)
}
if [ "$1" = "all" ]; then for e in A1 A2 A3 A4 A5 A6 A7 A8 B1 B2 B3 B4 B5a B5b B6 B7 B8 B9 B10 B11 B12 C1 C2 C3a C3b C4 C5 C6a C6b C6c C7 C8a C8b C9 C10 C11 C12 D1 D2 D3 D4 D4x D5 E1 E2 E3 E4 E5 E6 E7 E8 E9 E10 E11 F1 F2 F3 G1 G2 G2x; do run $e; done; else run "$1"; fi
