# run_ex1.ps1 - Lab 7, Lab Exercise 1: simulate the four pipeline registers (replaces ./run_lab.sh 1 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -o sim/tb_flops tb_flops.v flopr.v flopenr.v floprc.v flopenrc.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_flops }
# waveform: gtkwave logs/tb_flops.vcd
