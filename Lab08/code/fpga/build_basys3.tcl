# build_basys3.tcl - Vivado non-project flow for top_basys3 (Lab Exercise 17)
#   run from the fpga/ folder:   vivado -mode batch -source build_basys3.tcl
#   result: top_basys3.bit and the reports util.rpt, timing.rpt
set src [glob ../src/flopr.v ../src/flopenr.v ../src/floprc.v ../src/flopenrc.v ../src/mux2.v ../src/mux3.v \
               ../src/adder.v ../src/extend.v ../src/alu.v ../src/maindec.v ../src/aludec.v ../src/hazard.v \
               ../src/controller.v]
read_verilog $src
read_verilog {imem_rom.v debounce.v hex7seg.v regfile_dbg.v dmem_dbg.v datapath_dbg.v riscv_dbg.v cpu_board.v lab_demos.v top_basys3.v}
read_xdc basys3.xdc
add_files riscvtest64.txt
synth_design -top top_basys3 -part xc7a35tcpg236-1
opt_design
place_design
route_design
report_utilization -file util.rpt
report_timing_summary -file timing.rpt
write_bitstream -force top_basys3.bit
