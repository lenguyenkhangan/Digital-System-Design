# show_waves.ps1 [r007|t6]
#   r007 (default): the random program sim/rand/r007 on the complete processor
#   t6            : t6_m16 (backward branch, then jal exposes the PC)
param([string]$which = "r007")
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
$gtk = "C:\Users\Ngan\iverilog\gtkwave\bin\gtkwave.exe"
$d = if ($which -eq "t6") { "sim/t6_m16" } else { "sim/rand/r007" }
vvp -n sim/tb_top +dir=$d +trace +vcd
& $gtk "$d/wave.vcd" wave_r007.gtkw
