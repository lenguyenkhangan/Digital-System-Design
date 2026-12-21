# run_ex15.ps1 - Lab Exercise 15 (Step 9: flush -> the complete processor src/riscv.v + hazard.v + top.v)
#   Part A: riscvtest on top      -> PASS (16 events, last one in cycle 26), flushes in cycles 11, 21, 26
#   Part C: textbook testbench    -> "Simulation succeeded  (cycle 25)"
#   Part E: t3_branch on top      -> PASS (18 events, last one in cycle 50)
#           all 7 programs on all 4 processors (step6, step7, step8, top) -> staircase of PASS
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$progs = "riscvtest_nops", "riscvtest_fwd", "t1_forward", "riscvtest_br", "t2_lwstall", "riscvtest", "t3_branch"

# 1) (optional) re-create prog.hex and expected.tv with Python (already included in sim/)
if (Get-Command python -ErrorAction SilentlyContinue) {
  foreach ($p in $progs) {
    New-Item -ItemType Directory -Force sim/$p | Out-Null
    python tools/asm.py tests/$p.s sim/$p/prog.hex
    python tools/rvgold.py sim/$p/prog.hex sim/$p | Out-Null
  }
}

# 2) compile the four processors with the system testbench + the textbook testbench
$base = "adder.v alu.v aludec.v controller.v dmem.v extend.v flopenr.v flopenrc.v flopr.v floprc.v imem.v maindec.v mux2.v mux3.v regfile.v".Split(" ")
$cores = [ordered]@{
  "step6" = @("step6_top", (@("step6_writeback.v") + $base));
  "step7" = @("step7_top", (@("step7_forward.v", "forward.v", "datapath.v") + $base));
  "step8" = @("step8_top", (@("step8_stall.v", "hazard_ls.v", "forward.v", "datapath.v") + $base));
  "top"   = @("top",       (@("top.v", "riscv.v", "hazard.v", "datapath.v") + $base))
}
foreach ($k in $cores.Keys) {
  $c = $cores[$k]
  iverilog -g2005 "-DDUT=$($c[0])" -s tb_top -o sim/tb_$k tb/tb_top.v @($c[1])
  if ($LASTEXITCODE -ne 0) { exit }
}
iverilog -g2005 -s testbench -o sim/testbench tb/testbench.v @($cores["top"][1])
if ($LASTEXITCODE -ne 0) { exit }

# 3) Part A: riscvtest on the complete processor
Write-Host "`n===== Part A: riscvtest on the complete processor (expect PASS, cycle 26) =====" -ForegroundColor Cyan
vvp -n sim/tb_top +dir=sim/riscvtest +trace +vcd | Tee-Object logs/top_riscvtest.log

# 4) Part C: the textbook testbench (checks only the store of 25 to address 100)
Write-Host "`n===== Part C: textbook testbench (expect Simulation succeeded (cycle 25)) =====" -ForegroundColor Cyan
vvp -n sim/testbench | Tee-Object logs/textbook_testbench.log

# 5) Part E: t3_branch, then every program on every processor
Write-Host "`n===== Part E: t3_branch on the complete processor (expect PASS, cycle 50) =====" -ForegroundColor Cyan
vvp -n sim/tb_top +dir=sim/t3_branch +trace +vcd | Tee-Object logs/top_t3_branch.log

Write-Host "`n===== Part E: every program on every processor =====" -ForegroundColor Cyan
$lines = @("  program          step6    step7    step8    step9(top)")
foreach ($p in $progs) {
  $row = "  {0,-17}" -f $p
  foreach ($k in $cores.Keys) {
    $out = (vvp -n sim/tb_$k +dir=sim/$p 2>&1 | Out-String)
    if ($out -match "(?m)^PASS") { $row += "{0,-9}" -f "PASS" } else { $row += "{0,-9}" -f "fail" }
  }
  $lines += $row
}
$lines | Tee-Object logs/regression.log
