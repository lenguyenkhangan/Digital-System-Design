# wave_ex1.ps1 - Evidence 1.2: run tb_mux4_wave and open the waveform in GTKWave
$IV  = "C:\Users\Ngan\iverilog\bin\iverilog.exe"
$VVP = "C:\Users\Ngan\iverilog\bin\vvp.exe"
$GTK = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
Set-Location "$PSScriptRoot\sim"
& $IV -o tb_mux4_wave.vvp ../tb/tb_mux4_wave.v ../src/mux4.v
& $VVP -n tb_mux4_wave.vvp | Where-Object { $_ -notmatch "VCD info|finish called" }
& $GTK mux4_wave.vcd mux4_wave.gtkw
