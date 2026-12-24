# Timing constraints for the T7 demo on the DE2 (Cyclone II). Use the TimeQuest timing analyzer.
create_clock -name CLK50 -period 20.000 [get_ports {CLOCK_50}]
create_clock -name CLKB  -period 37.037 [get_ports {CLOCK_27}]
derive_pll_clocks
derive_clock_uncertainty
# the two clocks come from two different oscillators and are unrelated: every path between
# them goes through a synchronizer (Gray-coded pointers or the quasi-static CTRL register),
# so the timing analyser must not time them
set_clock_groups -asynchronous -group [get_clocks {CLK50}] -group [get_clocks {CLKB}]
# switches and buttons are asynchronous (synchronized in the design); LEDs and displays are slow
# (explicit port list: remove_from_collection is not available in the Quartus II 9.0 TimeQuest)
set_false_path -from [get_ports {KEY[*] SW[*]}]
set_false_path -to [all_outputs]
