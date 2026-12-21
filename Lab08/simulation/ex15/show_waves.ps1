# show_waves.ps1 [flush|stall|full|t3]
#   flush (default): riscvtest cycles 9-15: taken beq in cycle 11, PCSrcE = FlushD = FlushE = 1 (Figure 15.5)
#   stall          : riscvtest cycles 16-23: stall (18), forward from W (20), flush after jal (21) (Figure 15.6)
#   full           : riscvtest cycles 1-28, store of 25 to address 100 in cycle 26 (Figures 15.7, 15.8)
#   t3             : t3_branch cycles 1-26: two lost cycles at every backward jump (Figure 15.9)
param([string]$which = "flush")
Set-Location $PSScriptRoot
$gtk = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
switch ($which) {
  "stall" { & $gtk sim/riscvtest/wave.vcd wave_stall.gtkw }
  "full"  { & $gtk sim/riscvtest/wave.vcd wave_full.gtkw }
  "t3"    { & $gtk sim/t3_branch/wave.vcd wave_t3.gtkw }
  default { & $gtk sim/riscvtest/wave.vcd wave_flush.gtkw }
}
