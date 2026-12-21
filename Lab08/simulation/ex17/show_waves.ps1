# show_waves.ps1 - waveform of tb_board: STEP button -> debounced CPU clock, PCF, InstrD, hazard LEDs, done
Set-Location $PSScriptRoot
& "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe" logs/tb_board.vcd wave_board.gtkw
