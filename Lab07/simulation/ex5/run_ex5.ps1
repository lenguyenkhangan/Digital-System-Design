# run_ex5.ps1 - Lab 7, Lab Exercise 5: Fetch stage (replaces ./run_lab.sh 5 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim\lab05 | Out-Null
py -I prog/stage_expect.py lab5 prog/mipstest.asm sim/lab05      # assemble + expected values
iverilog -g2005 -o sim/l5 tb/tb_lab05_fetch.v fetch.v flopr.v adder.v imem.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/l5 }
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\lab05\wave.vcd
