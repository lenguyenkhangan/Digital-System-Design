# run_ex4.ps1 - Lab 7, Lab Exercise 4 (replaces ./run_lab.sh 4 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -o sim/tb_decoders tb_decoders.v maindec.v aludec.v; if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_decoders }
iverilog -g2005 -o sim/tb_controller tb_controller.v maindec.v aludec.v controller.v flopr.v floprc.v; if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_controller }
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\tb_controller.vcd
