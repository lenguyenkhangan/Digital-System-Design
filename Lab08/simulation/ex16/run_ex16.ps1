# run_ex16.ps1 - Lab Exercise 16 (verification of the complete processor), simulation only
#   Part 0: 8 unit tests + 4 directed system tests + textbook testbench on the complete processor (src/)
#   Part A: 200 constrained-random programs   -> "random: 200 PASS, 0 FAIL | ... avg CPI 1.112"
#   Part B: mutation analysis (18 mutants)    -> "killed by unit tests: 15 of 18  killed by system tests: 16 of 18"
#   Part C: own fault injection (C1, C2) and the improved test suite (C3: M13, C4: M16)
#           -> "killed by unit tests: 16 of 18  killed by system tests: 17 of 18"
# usage:  .\run_ex16.ps1            (everything, about 2 minutes)
#         .\run_ex16.ps1 A | B | C  (one part only; B and C need Part A to have run once)
param([string]$part = "all")
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$progs = "riscvtest", "t1_forward", "t2_lwstall", "t3_branch", "t6_m16"

# re-create prog.hex and expected.tv of the directed tests
foreach ($p in $progs) {
  New-Item -ItemType Directory -Force sim/$p | Out-Null
  python tools/asm.py tests/$p.s sim/$p/prog.hex
  python tools/rvgold.py sim/$p/prog.hex sim/$p | Out-Null
}
iverilog -g2005 -s tb_top -o sim/tb_top tb/tb_top.v (Get-ChildItem src/*.v).FullName
if ($LASTEXITCODE -ne 0) { exit }
iverilog -g2005 -s testbench -o sim/testbench tb/testbench.v (Get-ChildItem src/*.v).FullName

if ($part -eq "all") {
  Write-Host "`n===== Part 0: unit tests and directed system tests on src/ (expect all PASS) =====" -ForegroundColor Cyan
  $lines = @()
  foreach ($t in "tb_flops", "tb_mux", "tb_extend", "tb_alu", "tb_regfile", "tb_decoders", "tb_hazard", "tb_controller") {
    iverilog -g2005 -s $t -o sim/$t tb/$t.v (Get-ChildItem src/*.v).FullName
    $lines += (vvp -n sim/$t | Select-String -Pattern "^(PASS|FAIL)" | ForEach-Object { "  " + $_.Line })
  }
  foreach ($p in "riscvtest", "t1_forward", "t2_lwstall", "t3_branch") {
    $lines += (vvp -n sim/tb_top +dir=sim/$p | Select-String -Pattern "^(PASS|FAIL)" | ForEach-Object { "  " + $_.Line })
  }
  $lines += (vvp -n sim/testbench | Select-String -Pattern "Simulation|TIMEOUT" | ForEach-Object { "  textbook testbench: " + $_.Line })
  $lines | Tee-Object logs/part0_tests.log
}
if ($part -eq "all" -or $part -eq "A") {
  Write-Host "`n===== Part A: 200 constrained-random programs (about 30 s) =====" -ForegroundColor Cyan
  python tools/rand_test.py 200 | Tee-Object logs/partA_random.log
}
if ($part -eq "all" -or $part -eq "B") {
  Write-Host "`n===== Part B: mutation analysis, test suite of the manual (about 30 s) =====" -ForegroundColor Cyan
  python tools/mutate.py | Tee-Object logs/partB_mutate.log
}
if ($part -eq "all" -or $part -eq "C") {
  Write-Host "`n===== Part C, questions 1-2: own fault injection =====" -ForegroundColor Cyan
  python tools/part_c.py | Tee-Object logs/partC_fault.log
  Write-Host "`n===== Part C, questions 3-4: improved test suite (tb_controller_m13 + t6_m16) =====" -ForegroundColor Cyan
  python tools/mutate.py --improved | Tee-Object logs/partC_mutate_improved.log
}
