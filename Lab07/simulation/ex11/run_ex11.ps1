# run_ex11.ps1 - Lab 7, Lab Exercise 11: complete pipelined processor (replaces ./run_lab.sh 11 on Windows)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim | Out-Null
$files = "flopr.v","flopenr.v","floprc.v","flopenrc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v","regfile.v","alu.v","maindec.v","aludec.v","imem.v","dmem.v","controller.v","top.v","datapath.v","hazard.v","mips.v"
$progs = "mipstest","forward","loaduse","t1_forward","t2_lwstall","t3_branch","t4_program"
"=== 1. tb_hazard: directed test of the hazard unit ==="
iverilog -g2005 -o sim/tb_hazard tb/tb_hazard.v hazard.v; if ($LASTEXITCODE -ne 0) { exit 1 }
vvp -n sim/tb_hazard | Select-String -NotMatch "VCD info|finish"
foreach ($p in $progs) { py -I prog/mipsgold.py prog/$p.asm sim/$p | Out-Null }
iverilog -g2005 -DLAB11 -o sim/sys_LAB11 tb/tb_lab.v @files; if ($LASTEXITCODE -ne 0) { exit 1 }
"=== 2. mipstest.asm with full trace (Table 11.5) ==="
vvp -n sim/sys_LAB11 +dir=sim/mipstest +trace | Select-String -NotMatch "VCD info|readmemh|finish"
"=== 3. all other programs ==="
foreach ($p in $progs[1..6]) { vvp -n sim/sys_LAB11 +dir=sim/$p | Select-String "PASS|FAIL" }
"=== 4. original textbook testbench (7 -> address 84) ==="
iverilog -g2005 -o sim/book tb/testbench.v @files; if ($LASTEXITCODE -ne 0) { exit 1 }
vvp -n sim/book | Select-String "Simulation|TIMEOUT"
"=== 5. own program: sum10.asm (1+2+...+10 = 55 -> address 84) ==="
py -I prog/mipsgold.py prog/sum10.asm sim/sum10
vvp -n sim/sys_LAB11 +dir=sim/sum10 | Select-String "PASS|FAIL"
# waveform: C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe sim\mipstest\wave.vcd
