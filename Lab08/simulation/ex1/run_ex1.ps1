# run_ex1.ps1 - Lab 8, Lab Exercise 1: simulate the four pipeline registers (tb_flops, from the code pack)
#               and the DE2 top level lab8_ex1 (tb_lab8_ex1: the rows of Table H1.1 pressed on STEP)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_flops -o sim/tb_flops tb/tb_flops.v flopr.v flopenr.v floprc.v flopenrc.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_flops | Tee-Object logs/tb_flops.log }
iverilog -g2005 -s tb_lab8_ex1 -o sim/tb_lab8_ex1 tb/tb_lab8_ex1.v lab8_ex1.v debounce.v hex7seg.v flopr.v flopenr.v floprc.v flopenrc.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_lab8_ex1 | Tee-Object logs/tb_lab8_ex1.log }
# waveforms: gtkwave logs/tb_flops.vcd   and   gtkwave logs/tb_lab8_ex1.vcd
