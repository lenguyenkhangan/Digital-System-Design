# run_ex12.ps1 - Lab Exercise 12 (Step 6: Writeback stage, no hazard unit)
#   Part A: riscvtest_nops        -> must PASS (16 events, last one in cycle 47)
#   Part B: riscvtest (no nops)   -> must FAIL (data hazards, errors from cycle 7)
#   Check question 4: riscvtest_nops_1nop (one nop after "beq x4,x0,around" removed) -> FAIL
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null

# 1) (optional) re-create prog.hex and expected.tv with Python (already included in sim/)
if (Get-Command python -ErrorAction SilentlyContinue) {
  python tools/asm.py tests/riscvtest_nops.s      sim/riscvtest_nops/prog.hex
  python tools/asm.py tests/riscvtest_nops_1nop.s sim/riscvtest_nops_1nop/prog.hex
  Copy-Item riscvtest.txt sim/riscvtest/prog.hex
  foreach ($p in "riscvtest_nops", "riscvtest", "riscvtest_nops_1nop") { python tools/rvgold.py sim/$p/prog.hex sim/$p }
}

# 2) compile step 6 with the system testbench
$src = "step6_writeback.v adder.v alu.v aludec.v controller.v dmem.v extend.v flopenr.v flopenrc.v flopr.v floprc.v imem.v maindec.v mux2.v mux3.v regfile.v".Split(" ")
iverilog -g2005 -DDUT=step6_top -s tb_top -o sim/tb_step6 tb/tb_top.v @src
if ($LASTEXITCODE -ne 0) { exit }

# 3) run the three programs
Write-Host "`n===== Part A: riscvtest_nops (expect PASS) =====" -ForegroundColor Cyan
vvp -n sim/tb_step6 +dir=sim/riscvtest_nops +trace +vcd | Tee-Object logs/step6_riscvtest_nops.log
Write-Host "`n===== Part B: riscvtest without nops (expect FAIL) =====" -ForegroundColor Cyan
vvp -n sim/tb_step6 +dir=sim/riscvtest +vcd | Tee-Object logs/step6_riscvtest.log
Write-Host "`n===== Check question 4: one nop removed (expect FAIL) =====" -ForegroundColor Cyan
vvp -n sim/tb_step6 +dir=sim/riscvtest_nops_1nop +trace | Tee-Object logs/step6_riscvtest_nops_1nop.log
