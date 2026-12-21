# run_ex3.ps1 - Lab 8, Lab Exercise 3: simulate the ALU (tb_alu, 2010 vectors) and the DE2 top level lab8_ex3
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_alu -o sim/tb_alu tb/tb_alu.v alu.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_alu | Tee-Object logs/tb_alu.log }
iverilog -g2005 -s tb_lab8_ex3 -o sim/tb_lab8_ex3 tb/tb_lab8_ex3.v lab8_ex3.v alu.v hex7seg.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_lab8_ex3 | Tee-Object logs/tb_lab8_ex3.log }
# waveforms: gtkwave logs/tb_alu.vcd   and   gtkwave logs/tb_lab8_ex3.vcd
