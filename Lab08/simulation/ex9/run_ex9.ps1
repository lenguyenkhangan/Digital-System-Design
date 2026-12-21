# run_ex9.ps1 - Lab 8, Lab Exercise 9 (Step 3: control decoders + extend unit in Decode)
#   tb_step3 : 22 cycles compared with expected/step3_expected.hex {InstrD, ImmExtD, control word} (Table 9.1)
#   expected/step3_expected.hex was made with:  python tools/step_expect.py riscvtest.txt
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_step3 -o sim/tb_step3 tb/tb_step3.v step3_decode_ctrl.v flopenr.v flopenrc.v adder.v mux2.v imem.v regfile.v maindec.v aludec.v extend.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_step3 | Tee-Object logs/tb_step3.log }
# waveform: .\show_waves.ps1   (Figure 9.2, cycles 13-21)
