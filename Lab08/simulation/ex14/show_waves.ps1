# show_waves.ps1 [stall|br|ctrl]
#   stall (default): t2_lwstall, cycles 7-15: stalls in cycles 9, 12, 15 (Figure 14.3)
#   br             : riscvtest_br, stall of lw x2 -> add x9 (now x9 = 0x12 is correct)
#   ctrl           : riscvtest, control hazard: addi x5,x0,0 behind the taken beq is executed
param([string]$which = "stall")
Set-Location $PSScriptRoot
$gtk = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
switch ($which) {
  "br"    { & $gtk sim/riscvtest_br/wave.vcd wave_br.gtkw }
  "ctrl"  { & $gtk sim/riscvtest/wave.vcd    wave_ctrl.gtkw }
  default { & $gtk sim/t2_lwstall/wave.vcd   wave_stall.gtkw }
}
