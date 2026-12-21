# show_waves.ps1 - open the waveform of tb_step1 (Figure 7.2) in GTKWave
#   run run_ex7.ps1 first, so that logs/tb_step1.vcd exists
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_step1.vcd wave_step1.gtkw
