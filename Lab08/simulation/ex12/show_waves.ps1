# show_waves.ps1 [nops|hazard]
#   nops   (default): riscvtest_nops on step 6 (Figure 12.3: RegWriteW, RdW, ResultW)
#   hazard          : riscvtest without nops (Figure 12.4: SrcAE = x in cycle 5)
param([string]$which = "nops")
Set-Location $PSScriptRoot
$gtk = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
if ($which -eq "hazard") { & $gtk sim/riscvtest/wave.vcd wave_hazard.gtkw }
else                     { & $gtk sim/riscvtest_nops/wave.vcd wave_step6.gtkw }
