# run_ex2.ps1 - Lab 8, Lab Exercise 2: simulate mux2/mux3/adder (tb_mux), the extend unit (tb_extend)
#               and the DE2 top level lab8_ex2 (tb_lab8_ex2)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_mux -o sim/tb_mux tb/tb_mux.v mux2.v mux3.v adder.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_mux | Tee-Object logs/tb_mux.log }
iverilog -g2005 -s tb_extend -o sim/tb_extend tb/tb_extend.v extend.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_extend | Tee-Object logs/tb_extend.log }
iverilog -g2005 -s tb_lab8_ex2 -o sim/tb_lab8_ex2 tb/tb_lab8_ex2.v lab8_ex2.v extend.v hex7seg.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_lab8_ex2 | Tee-Object logs/tb_lab8_ex2.log }
# waveforms: gtkwave logs/tb_extend.vcd, logs/tb_lab8_ex2.vcd
