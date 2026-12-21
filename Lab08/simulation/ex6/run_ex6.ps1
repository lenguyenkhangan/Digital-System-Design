# run_ex6.ps1 - Lab 8, Lab Exercise 6: simulate the hazard unit
#   tb_hazard       : the 10 rows of Table H6.1 (as the manual)
#   tb_hazard_extra : 20000 random vectors against the lecture equations + the check-question cases
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
Write-Output "--- tb_hazard (Table H6.1) ---"
iverilog -g2005 -s tb_hazard -o sim/tb_hazard tb/tb_hazard.v hazard.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_hazard | Tee-Object logs/tb_hazard.log }
Write-Output "`n--- tb_hazard_extra ---"
iverilog -g2005 -s tb_hazard_extra -o sim/tb_hazard_extra tb/tb_hazard_extra.v hazard.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_hazard_extra | Tee-Object logs/tb_hazard_extra.log }
# waveform: .\show_waves.ps1
