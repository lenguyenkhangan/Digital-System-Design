# show_waves.ps1 - open the waveform of tb_step5 (Figure 11.2) in GTKWave
#   run run_ex11.ps1 first, so that logs/tb_step5.vcd exists
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_step5.vcd wave_step5.gtkw
