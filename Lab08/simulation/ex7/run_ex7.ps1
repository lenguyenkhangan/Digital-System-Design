# run_ex7.ps1 - Lab 8, Lab Exercise 7 (Step 1: the Fetch stage)
#   tb_step1       : 12 cycles compared with expected/step1_expected.hex + redirect to 0x10 (as the manual)
#   tb_step1_extra : check question 2 (PC runs on: cycle 22, and the wrap at PC = 0x100)
#   expected/step1_expected.hex was made with:  python tools/step_expect.py riscvtest.txt
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$src = "step1_fetch.v", "flopenr.v", "adder.v", "mux2.v", "imem.v"
Write-Output "--- tb_step1 ---"
iverilog -g2005 -s tb_step1 -o sim/tb_step1 tb/tb_step1.v $src
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_step1 | Tee-Object logs/tb_step1.log }
Write-Output "`n--- tb_step1_extra ---"
iverilog -g2005 -s tb_step1_extra -o sim/tb_step1_extra tb/tb_step1_extra.v $src
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_step1_extra | Tee-Object logs/tb_step1_extra.log }
# waveform: .\show_waves.ps1   (Figure 7.2)
