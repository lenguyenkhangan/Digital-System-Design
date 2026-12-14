# run_ex10.ps1 - Lab 7, Lab Exercise 10: load-use stall (replaces ./run_lab.sh 10 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim | Out-Null
$files = "flopr.v","flopenr.v","floprc.v","flopenrc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v","regfile.v","alu.v","maindec.v","aludec.v","imem.v","dmem.v","controller.v","top.v","datapath.v","hazard.v","mips.v"
foreach ($p in "loaduse","forward","mipstest") { py -I prog/mipsgold.py prog/$p.asm sim/$p | Out-Null }
iverilog -g2005 -DLAB10 -o sim/sys_LAB10 tb/tb_lab.v @files
if ($LASTEXITCODE -ne 0) { exit 1 }
"=== loaduse.asm (must PASS) ==="
vvp -n sim/sys_LAB10 +dir=sim/loaduse +trace | Select-String -NotMatch "VCD info|readmemh|finish"
"=== forward.asm (must PASS) ==="
vvp -n sim/sys_LAB10 +dir=sim/forward | Select-String "PASS|FAIL"
"=== mipstest.asm on the Lab 10 processor (expected to FAIL: no branches yet) ==="
vvp -n sim/sys_LAB10 +dir=sim/mipstest | Select-String "ERROR|PASS|FAIL" | Select-Object -First 6
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\loaduse\wave.vcd
