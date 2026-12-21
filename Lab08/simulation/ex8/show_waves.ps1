# show_waves.ps1 - open the waveform of tb_step2 (Figure 8.2) in GTKWave
#   run run_ex8.ps1 first, so that logs/tb_step2.vcd exists
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_step2.vcd wave_step2.gtkw
