# Timing constraints (generated). Board clock 50 MHz.
create_clock -name CLK50 -period 20.000 [get_ports {CLOCK_50}]
create_clock -name CLKB -period 20.000 [get_ports {CLOCK2_50}]
derive_pll_clocks
derive_clock_uncertainty
# the two clocks are unrelated: every path between them goes through a synchronizer
# (Gray-coded pointers or a handshake), so the timing analyser must not time them
set_clock_groups -asynchronous -group [get_clocks {CLK50}] -group [get_clocks {CLKB}]
# switches, buttons, UART RX and header inputs are asynchronous (synchronized in the design);
# LEDs, displays and serial outputs are slow compared with the clock
set_false_path -from [remove_from_collection [all_inputs] [get_ports {CLOCK_50 CLOCK2_50}]]
set_false_path -to [all_outputs]
