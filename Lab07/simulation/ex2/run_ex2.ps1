# run_ex2.ps1 - Lab 7, Lab Exercise 2 (replaces ./run_lab.sh 2 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$S = "mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v"
iverilog -g2005 -o sim/tb_mux  tb_mux.v  @S; if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_mux }
iverilog -g2005 -o sim/tb_misc tb_misc.v @S; if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_misc }
