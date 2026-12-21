# show_waves.ps1 - open the waveform of tb_step3 (Figure 9.2: cycles 13-21) in GTKWave
#   run run_ex9.ps1 first, so that logs/tb_step3.vcd exists
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_step3.vcd wave_step3.gtkw
