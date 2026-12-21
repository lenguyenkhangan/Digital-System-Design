# run_ex14.ps1 - Lab Exercise 14 (Step 8: forwarding + load-use stall, no flush yet)
#   Part A: t2_lwstall     -> PASS (19 events, last one in cycle 29), 5 stalls: cycles 9,12,15,21,24
#   Part B: riscvtest_br   -> PASS (the load-use hazard of ex13 is gone)
#   Part C: riscvtest      -> FAIL (6 errors, first: x5 <- 0 in cycle 14 = control hazard, step 9)
#   extra : riscvtest_fwd  -> PASS (the stall does not break step 7's program)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$progs = "t2_lwstall", "riscvtest_br", "riscvtest", "riscvtest_fwd"

# 1) (optional) re-create prog.hex and expected.tv with Python (already included in sim/)
if (Get-Command python -ErrorAction SilentlyContinue) {
  foreach ($p in $progs) {
    New-Item -ItemType Directory -Force sim/$p | Out-Null
    python tools/asm.py tests/$p.s sim/$p/prog.hex
    python tools/rvgold.py sim/$p/prog.hex sim/$p | Out-Null
  }
}

# 2) compile step 8 with the system testbench
$src = "step8_stall.v hazard_ls.v forward.v datapath.v adder.v alu.v aludec.v controller.v dmem.v extend.v flopenr.v flopenrc.v flopr.v floprc.v imem.v maindec.v mux2.v mux3.v regfile.v".Split(" ")
iverilog -g2005 -DDUT=step8_top -s tb_top -o sim/tb_step8 tb/tb_top.v @src
if ($LASTEXITCODE -ne 0) { exit }

# 3) run the programs
Write-Host "`n===== Part A: t2_lwstall (expect PASS, 5 stalls) =====" -ForegroundColor Cyan
vvp -n sim/tb_step8 +dir=sim/t2_lwstall +trace +vcd | Tee-Object logs/step8_t2_lwstall.log
Write-Host "`n===== Part B: riscvtest_br (expect PASS) =====" -ForegroundColor Cyan
vvp -n sim/tb_step8 +dir=sim/riscvtest_br +trace +vcd | Tee-Object logs/step8_riscvtest_br.log
Write-Host "`n===== Part C: riscvtest, control hazard (expect FAIL) =====" -ForegroundColor Cyan
vvp -n sim/tb_step8 +dir=sim/riscvtest +trace +vcd | Tee-Object logs/step8_riscvtest.log
Write-Host "`n===== extra: riscvtest_fwd (expect PASS) =====" -ForegroundColor Cyan
vvp -n sim/tb_step8 +dir=sim/riscvtest_fwd | Tee-Object logs/step8_riscvtest_fwd.log
