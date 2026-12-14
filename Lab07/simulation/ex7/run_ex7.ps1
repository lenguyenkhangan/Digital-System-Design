# run_ex7.ps1 - Lab 7, Lab Exercise 7: Fetch + Decode + Execute (replaces ./run_lab.sh 7 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim\lab07 | Out-Null
py -I prog/stage_expect.py lab7 prog/decode.asm sim/lab07        # assemble + expected values
iverilog -g2005 -o sim/l7 tb/tb_lab07_execute.v execute.v flopr.v floprc.v flopenrc.v adder.v imem.v regfile.v signext.v maindec.v aludec.v mux2.v alu.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/l7 }
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\lab07\wave.vcd
