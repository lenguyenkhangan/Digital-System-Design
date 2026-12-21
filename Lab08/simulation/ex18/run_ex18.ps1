# run_ex18.ps1 - Lab Exercise 18 (optional): extension bne and jalr
#   Part A: the EXTENDED processor (src/ + the 4 files of ext/) on all programs -> 7 x PASS (t6_jalr is our own)
#           ext_t4_bne: 25 events, cycle 60     ext_t5_call: 33 events, cycle 71
#   Part B: the BASE processor of ex15 on t4_bne -> FAIL (bne executed as beq), first error in cycle 10
#   Part C: own mutants of the extension (check question 3): X1-X4, all killed thanks to t6_jalr
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$progs = "riscvtest", "t1_forward", "t2_lwstall", "t3_branch", "t4_bne", "t5_call", "t6_jalr"

# 1) assemble and run the golden model WITH --ext (bne and jalr)
foreach ($p in $progs) {
  New-Item -ItemType Directory -Force sim/ext_$p | Out-Null
  python tools/asm.py tests/$p.s sim/ext_$p/prog.hex
  python tools/rvgold.py sim/ext_$p/prog.hex sim/ext_$p --ext | Out-Null
}

# 2) compile: extended processor = src/ without maindec/controller/datapath/riscv + ext/
$ext  = (Get-ChildItem src/*.v | Where-Object { $_.Name -notin "maindec.v", "controller.v", "datapath.v", "riscv.v" }).FullName
$ext += (Get-ChildItem ext/*.v).FullName
iverilog -g2005 -s tb_top -o sim/tb_ext tb/tb_top.v @ext
if ($LASTEXITCODE -ne 0) { exit }
iverilog -g2005 -s tb_top -o sim/tb_base tb/tb_top.v (Get-ChildItem src/*.v).FullName
if ($LASTEXITCODE -ne 0) { exit }

# 3) Part A
Write-Host "`n===== Part A: extended processor, all programs (expect 7 x PASS) =====" -ForegroundColor Cyan
$lines = @()
foreach ($p in $progs) {
  $lines += (vvp -n sim/tb_ext +dir=sim/ext_$p | Select-String -Pattern "^(PASS|FAIL)" | ForEach-Object { "  " + $_.Line })
}
$lines | Tee-Object logs/partA_ext_all.log
Write-Host "`n----- trace of t5_call on the extended processor -----" -ForegroundColor Cyan
vvp -n sim/tb_ext +dir=sim/ext_t5_call +trace +vcd | Tee-Object logs/ext_t5_call_trace.log
vvp -n sim/tb_ext +dir=sim/ext_t4_bne +trace +vcd | Out-File -Encoding utf8 logs/ext_t4_bne_trace.log

# 4) Part B
Write-Host "`n===== Part B: BASE processor (ex15) on t4_bne (expect FAIL, first error in cycle 10) =====" -ForegroundColor Cyan
vvp -n sim/tb_base +dir=sim/ext_t4_bne | Tee-Object logs/partB_base_t4_bne.log
Write-Host "`n----- BASE processor on t5_call (expect FAIL: jalr unknown) -----" -ForegroundColor Cyan
vvp -n sim/tb_base +dir=sim/ext_t5_call | Select-Object -First 8 | Tee-Object logs/partB_base_t5_call.log

# 5) Part C
Write-Host "`n===== Part C: own mutants of the extension =====" -ForegroundColor Cyan
python tools/mutate_ext.py | Tee-Object logs/partC_mutate_ext.log
