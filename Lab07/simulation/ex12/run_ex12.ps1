# run_ex12.ps1 - Lab 7, Lab Exercise 12: regression of all test programs + simple lint (replaces ./run_lab.sh 12)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim | Out-Null
$files = "flopr.v","flopenr.v","floprc.v","flopenrc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v","regfile.v","alu.v","maindec.v","aludec.v","imem.v","dmem.v","controller.v","top.v","datapath.v","hazard.v","mips.v"
$progs = "mipstest","forward","loaduse","t1_forward","t2_lwstall","t3_branch","t4_program","t5_mine"
"=== regression (Table 12.1 + own program t5_mine) ==="
foreach ($p in $progs) { py -I prog/mipsgold.py prog/$p.asm sim/$p | Out-Null }
iverilog -g2005 -DLAB11 -o sim/sys tb/tb_lab.v @files; if ($LASTEXITCODE -ne 0) { exit 1 }
foreach ($p in $progs) { vvp -n sim/sys +dir=sim/$p | Select-String "PASS|FAIL" }
"=== lint (iverilog -Wall, Verilator is not installed) ==="
iverilog -g2005 -Wall -o sim/lint $files
if ($LASTEXITCODE -eq 0) { "lint: compiled, warnings (if any) are listed above" }
