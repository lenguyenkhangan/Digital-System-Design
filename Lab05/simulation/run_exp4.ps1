# run_exp4.ps1 - Experiment 4: complete processor (Icarus Verilog)
$IV  = "C:\Users\Ngan\iverilog\bin\iverilog.exe"
$VVP = "C:\Users\Ngan\iverilog\bin\vvp.exe"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force sim\out | Out-Null
Copy-Item prog\*.dat, prog\*_trace.tv sim\out -Force
$CPU = "rtl/mux2.v","rtl/adder.v","rtl/sl2.v","rtl/signext.v","rtl/flopenr.v","rtl/regfile.v","rtl/alu.v",
       "rtl/aludec.v","rtl/maindec.v","rtl/controller.v","rtl/datapath.v","rtl/mips.v","rtl/imem.v","rtl/dmem.v","rtl/top.v"
Write-Host "== Experiment 4: tb_top_manual"
& $IV -g2005 -o sim/out/tb_top_manual.vvp $CPU tb/tb_top_manual.v
Push-Location sim\out; & $VVP -n tb_top_manual.vvp | Tee-Object tb_top_manual.log; Pop-Location
foreach ($p in "memfile","fib") {
  Write-Host ""
  Write-Host "== Experiment 4: $p"
  & $IV -g2005 -o "sim/out/tb_top_$p.vvp" ('-Ptb_top.PROG=\"' + $p + '\"') $CPU tb/tb_top.v
  Push-Location sim\out; & $VVP -n "tb_top_$p.vvp" | Tee-Object "tb_top_$p.log"; Pop-Location
}
