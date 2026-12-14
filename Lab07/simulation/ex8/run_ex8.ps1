# run_ex8.ps1 - Lab 7, Lab Exercise 8: Memory + Writeback (replaces ./run_lab.sh 8 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim | Out-Null
$S = "flopr.v","flopenr.v","floprc.v","flopenrc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v","regfile.v","alu.v","maindec.v","aludec.v","imem.v","dmem.v","controller.v","top.v","datapath.v","mips.v"
py -I prog/mipsgold.py prog/nohazard.asm sim/nohazard | Out-Null
py -I prog/mipsgold.py prog/forward.asm  sim/forward  | Out-Null
iverilog -g2005 -DLAB8 -o sim/sys_LAB8 tb/tb_lab.v @S
if ($LASTEXITCODE -ne 0) { exit 1 }
"=== nohazard.asm (must PASS) ==="
vvp -n sim/sys_LAB8 +dir=sim/nohazard +trace
"=== forward.asm on the Lab 8 processor (expected to FAIL: no forwarding yet) ==="
vvp -n sim/sys_LAB8 +dir=sim/forward +trace | Select-String "ERROR|PASS|FAIL" | Select-Object -First 6
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\nohazard\wave.vcd   (or sim\forward\wave.vcd)
