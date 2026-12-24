# Creates and compiles the Quartus II project for the DE2 (Cyclone II):
#   quartus_sh -t create_project.tcl        (tested target: Quartus II 9.0)
load_package flow
set name t7_async_fifo_de2_stp
project_new $name -overwrite
set_global_assignment -name FAMILY "Cyclone II"
set_global_assignment -name DEVICE EP2C35F672C6
set_global_assignment -name TOP_LEVEL_ENTITY de2_top
foreach f {sync_2ff rst_sync hex7seg cdc_sync gray_ptr gray2bin fifo_mem async_fifo b_worker apb_fifo apb_master apb_prog_seq fifo_demo_rom fifo_system} {
    set_global_assignment -name VERILOG_FILE ../../rtl/$f.v
}
set_global_assignment -name VERILOG_FILE ../de2/de2_top.v
# Quartus II 9.0 uses the Classic Timing Analyzer by default for Cyclone II: switch to TimeQuest
# so that the SDC file (clocks + asynchronous clock groups) is used
set_global_assignment -name USE_TIMEQUEST_TIMING_ANALYZER ON
set_global_assignment -name SDC_FILE ../de2/de2.sdc
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
# fifo_mem has an asynchronous read port; Cyclone II has no LUT-RAM, so keep it in logic
# registers instead of letting Quartus convert it into a dual-clock M4K block
set_global_assignment -name AUTO_RAM_RECOGNITION OFF
source ../de2/de2_pins.tcl
project_close
