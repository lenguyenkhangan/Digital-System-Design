# show_waves.ps1 - open the waveform of tb_hazard (one row of Table H6.1 per ns) in GTKWave
#   run run_ex6.ps1 first, so that logs/tb_hazard.vcd exists
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_hazard.vcd wave_hazard.gtkw
