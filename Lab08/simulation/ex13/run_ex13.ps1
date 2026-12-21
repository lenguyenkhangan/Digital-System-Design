# run_ex13.ps1 - Lab Exercise 13 (Step 7: forwarding, no stall, no flush)
#   Part A: riscvtest_fwd   -> PASS (16 events, last one in cycle 26)
#   Part B: t1_forward      -> PASS (14 events, last one in cycle 18)
#   Part C: riscvtest_br    -> FAIL (load-use hazard: x9 <- 6b in cycle 21)
#   extra : riscvtest_nops  -> PASS (forwarding does not break the hazard-free program)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$progs = "riscvtest_fwd", "t1_forward", "riscvtest_br", "riscvtest_nops"

# 1) (optional) re-create prog.hex and expected.tv with Python (already included in sim/)
if (Get-Command python -ErrorAction SilentlyContinue) {
  foreach ($p in $progs) {
    python tools/asm.py tests/$p.s sim/$p/prog.hex
    python tools/rvgold.py sim/$p/prog.hex sim/$p
  }
}

# 2) compile step 7 with the system testbench
$src = "step7_forward.v forward.v datapath.v adder.v alu.v aludec.v controller.v dmem.v extend.v flopenr.v flopenrc.v flopr.v floprc.v imem.v maindec.v mux2.v mux3.v regfile.v".Split(" ")
iverilog -g2005 -DDUT=step7_top -s tb_top -o sim/tb_step7 tb/tb_top.v @src
if ($LASTEXITCODE -ne 0) { exit }

# 3) run the programs
Write-Host "`n===== Part A: riscvtest_fwd (expect PASS) =====" -ForegroundColor Cyan
vvp -n sim/tb_step7 +dir=sim/riscvtest_fwd +trace +vcd | Tee-Object logs/step7_riscvtest_fwd.log
Write-Host "`n===== Part B: t1_forward (expect PASS) =====" -ForegroundColor Cyan
vvp -n sim/tb_step7 +dir=sim/t1_forward +trace +vcd | Tee-Object logs/step7_t1_forward.log
Write-Host "`n===== Part C: riscvtest_br, load-use hazard (expect FAIL) =====" -ForegroundColor Cyan
vvp -n sim/tb_step7 +dir=sim/riscvtest_br +trace +vcd | Tee-Object logs/step7_riscvtest_br.log
Write-Host "`n===== extra: riscvtest_nops (expect PASS) =====" -ForegroundColor Cyan
vvp -n sim/tb_step7 +dir=sim/riscvtest_nops | Tee-Object logs/step7_riscvtest_nops.log
