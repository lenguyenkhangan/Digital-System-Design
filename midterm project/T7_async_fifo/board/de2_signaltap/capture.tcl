# 1. connect the DE2 (USB-Blaster) and switch it on, SW17 down
# 2. quartus_pgm -m jtag -o "p;t7_async_fifo_de2_stp.sof"
# 3. quartus_stp -t capture.tcl
# Both analyzers are armed together, so that they catch the same word. The data are stored
# in de2_signaltap.stp (open it with quartus_stpw).
if {[catch {get_hardware_names} hw] || [llength $hw] == 0} { puts "NO BOARD: no USB-Blaster found"; exit 1 }
set hw  [lindex $hw 0]
set dev [lindex [get_device_names -hardware_name $hw] 0]
puts "Board: $hw  $dev"
open_session -name de2_signaltap.stp
run_multiple_start
foreach i {0 1} {
    run -hardware_name $hw -device_name $dev -instance auto_signaltap_$i -signal_set signal_set_$i -trigger trigger_$i -data_log log_$i -timeout 10
}
run_multiple_end
puts "capture done"
close_session
