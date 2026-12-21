# show_waves.ps1 [fwd|t1|loaduse]
#   fwd     (default): riscvtest_fwd, forwarding in cycles 4-11 (Figure 13.2)
#   t1               : t1_forward (corner cases: Memory has priority, x0 never forwarded)
#   loaduse          : riscvtest_br, load-use hazard (add x9 gets the address 0x60)
param([string]$which = "fwd")
Set-Location $PSScriptRoot
$gtk = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
switch ($which) {
  "t1"      { & $gtk sim/t1_forward/wave.vcd   wave_t1.gtkw }
  "loaduse" { & $gtk sim/riscvtest_br/wave.vcd wave_loaduse.gtkw }
  default   { & $gtk sim/riscvtest_fwd/wave.vcd wave_fwd.gtkw }
}
