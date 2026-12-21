# run_ex5.ps1 - Lab 8, Lab Exercise 5: simulate the decoders (tb_decoders), the pipelined controller
#               (tb_controller) and the DE2 top level lab8_ex5 (tb_lab8_ex5)
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
Write-Output "--- Part A: main decoder + ALU decoder ---"
iverilog -g2005 -s tb_decoders -o sim/tb_decoders tb/tb_decoders.v maindec.v aludec.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_decoders | Tee-Object logs/tb_decoders.log }
Write-Output "`n--- Part B: pipelined controller ---"
iverilog -g2005 -s tb_controller -o sim/tb_controller tb/tb_controller.v controller.v maindec.v aludec.v flopr.v floprc.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_controller | Tee-Object logs/tb_controller.log }
Write-Output "`n--- DE2 top level lab8_ex5 ---"
iverilog -g2005 -s tb_lab8_ex5 -o sim/tb_lab8_ex5 tb/tb_lab8_ex5.v lab8_ex5.v maindec.v aludec.v hex7seg.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_lab8_ex5 | Tee-Object logs/tb_lab8_ex5.log }
# waveforms: .\show_waves.ps1 controller   (Figure 5.1)
