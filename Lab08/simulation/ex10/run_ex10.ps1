# run_ex10.ps1 - Lab 8, Lab Exercise 10 (Step 4: the Execute stage)
#   tb_step4 : 26 cycles compared with expected/step4_expected.hex (Table 10.1)
#   expected/step4_expected.hex was made with:  python tools/step_expect.py riscvtest.txt
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_step4 -o sim/tb_step4 tb/tb_step4.v step4_execute.v flopenr.v flopenrc.v floprc.v adder.v mux2.v imem.v regfile.v maindec.v aludec.v extend.v alu.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_step4 | Tee-Object logs/tb_step4.log }
# waveform: .\show_waves.ps1   (Figure 10.2, cycles 15-26)
