# run_ex9.ps1 - Lab 7, Lab Exercise 9: forwarding (replaces ./run_lab.sh 9 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim | Out-Null
$files = "flopr.v","flopenr.v","floprc.v","flopenrc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v","regfile.v","alu.v","maindec.v","aludec.v","imem.v","dmem.v","controller.v","top.v","datapath.v","hazard.v","mips.v"
py -I prog/mipsgold.py prog/forward.asm sim/forward | Out-Null
py -I prog/mipsgold.py prog/loaduse.asm sim/loaduse | Out-Null
iverilog -g2005 -DLAB9 -o sim/sys_LAB9 tb/tb_lab.v @files
if ($LASTEXITCODE -ne 0) { exit 1 }
"=== forward.asm (must PASS) ==="
vvp -n sim/sys_LAB9 +dir=sim/forward +trace | Select-String -NotMatch "VCD info|readmemh|finish"
"=== loaduse.asm on the Lab 9 processor (expected to FAIL: no stall yet) ==="
vvp -n sim/sys_LAB9 +dir=sim/loaduse +trace | Select-String "ERROR|PASS|FAIL" | Select-Object -First 6
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\forward\wave.vcd
