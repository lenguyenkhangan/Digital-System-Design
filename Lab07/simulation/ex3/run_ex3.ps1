# run_ex3.ps1 - Lab 7, Lab Exercise 3 (replaces ./run_lab.sh 3 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -o sim/tb_alu     tb_alu.v     alu.v;     if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_alu }
iverilog -g2005 -o sim/tb_regfile tb_regfile.v regfile.v; if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_regfile }
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe logs\tb_regfile.vcd
