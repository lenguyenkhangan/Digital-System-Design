# run_ex0.ps1 - Lab 8, Lab Exercise 0: simulate the DE2 top level (switches -> LEDs and digits)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_lab8_ex0 -o sim/tb_lab8_ex0 tb/tb_lab8_ex0.v lab8_ex0.v lab0_demo.v hex7seg.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_lab8_ex0 | Tee-Object logs/tb_lab8_ex0.log }
# waveform: gtkwave logs/tb_lab8_ex0.vcd
