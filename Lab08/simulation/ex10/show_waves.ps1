# show_waves.ps1 - open the waveform of tb_step4 (Figure 10.2: cycles 15-26, jal and beq set PCSrcE) in GTKWave
#   run run_ex10.ps1 first, so that logs/tb_step4.vcd exists
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_step4.vcd wave_step4.gtkw
