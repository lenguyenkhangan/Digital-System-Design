# run_exp2.ps1 - Experiment 2: controller testbench (Icarus Verilog)
$IV  = "C:\Users\Ngan\iverilog\bin\iverilog.exe"
$VVP = "C:\Users\Ngan\iverilog\bin\vvp.exe"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force sim\out | Out-Null
Write-Host "== Experiment 2: controller"
& $IV -g2005 -o sim/out/tb_controller.vvp rtl/maindec.v rtl/aludec.v rtl/controller.v tb/tb_controller.v
Push-Location sim\out
& $VVP -n tb_controller.vvp | Tee-Object tb_controller.log
Pop-Location
