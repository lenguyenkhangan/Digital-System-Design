# show_waves.ps1 - open the waveforms of Lab Exercise 4 in GTKWave with the signals already selected
#   usage:  .\show_waves.ps1 regfile    (Figure 4.1: x9 written at the falling edge, t = 340 ns)
#           .\show_waves.ps1 mem        (imem reads riscvtest, dmem writes at the rising edge)
#           .\show_waves.ps1 posedge    (check question 1: regfile written on the rising edge)
#   run run_ex4.ps1 first, so that the .vcd files exist in logs/
param([string]$which = "regfile")
Set-Location $PSScriptRoot
$gtkwave = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
switch ($which) {
  "regfile" { & $gtkwave logs/tb_regfile.vcd         wave_regfile.gtkw }
  "mem"     { & $gtkwave logs/tb_mem.vcd             wave_mem.gtkw }
  "posedge" { & $gtkwave logs/tb_regfile_posedge.vcd wave_regfile_posedge.gtkw }
  default   { Write-Output "use: regfile, mem or posedge" }
}
