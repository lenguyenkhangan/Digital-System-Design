# run_ex8.ps1 - Lab 8, Lab Exercise 8 (Step 2: Decode register + register file)
#   tb_step2 : 22 cycles compared with expected/step2_expected.hex {PCD, InstrD, RD1D, RD2D} (Table 8.1)
#   expected/step2_expected.hex was made with:  python tools/step_expect.py riscvtest.txt
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
iverilog -g2005 -s tb_step2 -o sim/tb_step2 tb/tb_step2.v step2_decode.v flopenr.v flopenrc.v adder.v mux2.v imem.v regfile.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_step2 | Tee-Object logs/tb_step2.log }
# waveform: .\show_waves.ps1   (Figure 8.2)
