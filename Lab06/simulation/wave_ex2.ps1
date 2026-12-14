# wave_ex2.ps1 - Evidence 2.2: open the tb_flopenr waveform in GTKWave (run .\run_ex.ps1 2 first)
$GTK = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
Set-Location "$PSScriptRoot\sim"
& $GTK flopenr.vcd flopenr.gtkw
