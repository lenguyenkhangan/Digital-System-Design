#!/bin/sh
# synth_yosys.sh - open-source synthesis check of top_basys3 for a Xilinx 7-series device (Yosys)
#   run from the fpga/ folder: sh synth_yosys.sh   ->  ../logs/yosys_basys3.log
SRC="../src/flopr.v ../src/flopenr.v ../src/floprc.v ../src/flopenrc.v ../src/mux2.v ../src/mux3.v ../src/adder.v ../src/extend.v ../src/alu.v ../src/maindec.v ../src/aludec.v ../src/hazard.v ../src/controller.v"
yosys -p "read_verilog $SRC imem_rom.v debounce.v hex7seg.v regfile_dbg.v dmem_dbg.v datapath_dbg.v riscv_dbg.v cpu_board.v lab_demos.v top_basys3.v; synth_xilinx -top top_basys3 -flatten; stat; check" > ../logs/yosys_basys3.log
grep -A30 "Printing statistics" ../logs/yosys_basys3.log | grep -E "LUT|FD|RAM|CARRY|MUXF|BUFG|cells" | tail -15
