# Creates and compiles the Quartus project:   quartus_sh -t create_project.tcl
load_package flow
set name t7_async_fifo_de10_lite
project_new $name -overwrite
set_global_assignment -name FAMILY "MAX 10"
set_global_assignment -name DEVICE 10M50DAF484C7G
set_global_assignment -name TOP_LEVEL_ENTITY de10_lite_top
foreach f {sync_2ff rst_sync hex7seg cdc_sync gray_ptr gray2bin fifo_mem async_fifo b_worker apb_fifo apb_master apb_prog_seq fifo_demo_rom fifo_system} {
    set_global_assignment -name VERILOG_FILE ../../rtl/$f.v
}
set_global_assignment -name VERILOG_FILE de10_lite_top.v
set_global_assignment -name SDC_FILE de10_lite.sdc
set_global_assignment -name RESERVE_ALL_UNUSED_PINS_WEAK_PULLUP "AS INPUT TRI-STATED"
source de10_lite_pins.tcl
execute_flow -compile
project_close
