# run_ex6.ps1 - Lab 7, Lab Exercise 6: Fetch + Decode (replaces ./run_lab.sh 6 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim\lab06 | Out-Null
py -I prog/stage_expect.py lab6 prog/decode.asm sim/lab06        # assemble + expected values
iverilog -g2005 -o sim/l6 tb/tb_lab06_decode.v decode.v flopr.v flopenrc.v adder.v imem.v regfile.v signext.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/l6 }
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\lab06\wave.vcd
