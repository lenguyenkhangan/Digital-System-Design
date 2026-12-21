# run_ex11.ps1 - Lab 8, Lab Exercise 11 (Step 5: the Memory stage)
#   tb_step5 : 26 cycles compared with expected/step5_expected.hex (Table 11.1)
#   expected/step5_expected.hex was made with:  python tools/step_expect.py riscvtest.txt
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_step5 -o sim/tb_step5 tb/tb_step5.v step5_memory.v flopr.v flopenr.v flopenrc.v floprc.v adder.v mux2.v imem.v dmem.v regfile.v maindec.v aludec.v extend.v alu.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_step5 | Tee-Object logs/tb_step5.log }
# waveform: .\show_waves.ps1   (Figure 11.2: sw in cycles 17 and 24, lw in cycle 18)
