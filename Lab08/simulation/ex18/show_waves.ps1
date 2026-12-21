# show_waves.ps1 [call|bne]
#   call (default): t5_call - jal ra,sum / bne loop / lw t1 -> jalr x0,0(t1) (stall, then return)
#   bne           : t4_bne  - counting loop with a backward bne (taken 9 times)
param([string]$which = "call")
Set-Location $PSScriptRoot
$gtk = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
if ($which -eq "bne") { & $gtk sim/ext_t4_bne/wave.vcd wave_ext.gtkw } else { & $gtk sim/ext_t5_call/wave.vcd wave_ext.gtkw }
