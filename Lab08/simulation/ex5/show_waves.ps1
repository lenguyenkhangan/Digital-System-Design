# show_waves.ps1 - open the waveforms of Lab Exercise 5 in GTKWave with the signals already selected
#   usage:  .\show_waves.ps1 controller   (Figure 5.1: control signals moving through E, M, W)
#           .\show_waves.ps1 decoders     (one instruction per ns step, all control outputs)
#   run run_ex5.ps1 first, so that the .vcd files exist in logs/
param([string]$which = "controller")
Set-Location $PSScriptRoot
$gtkwave = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
switch ($which) {
  "controller" { & $gtkwave logs/tb_controller.vcd wave_controller.gtkw }
  "decoders"   { & $gtkwave logs/tb_decoders.vcd   wave_decoders.gtkw }
  default      { Write-Output "use: controller or decoders" }
}
