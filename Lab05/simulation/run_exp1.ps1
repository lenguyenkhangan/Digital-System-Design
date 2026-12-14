# run_exp1.ps1 - Experiment 1: 9 unit testbenches (Icarus Verilog)
$IV  = "C:\Users\Ngan\iverilog\bin\iverilog.exe"
$VVP = "C:\Users\Ngan\iverilog\bin\vvp.exe"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force sim\out | Out-Null
Copy-Item tb\alu.tv, prog\*.dat sim\out -Force
$tests = [ordered]@{
  tb_mux2    = "rtl/mux2.v", "tb/tb_mux2.v"
  tb_adder   = "rtl/adder.v", "tb/tb_adder.v"
  tb_signext = "rtl/signext.v", "rtl/sl2.v", "tb/tb_signext.v"
  tb_flopenr = "rtl/flopr.v", "rtl/flopenr.v", "tb/tb_flopenr.v"
  tb_regfile = "rtl/regfile.v", "tb/tb_regfile.v"
  tb_alu     = "rtl/alu.v", "tb/tb_alu.v"
  tb_aludec  = "rtl/aludec.v", "tb/tb_aludec.v"
  tb_maindec = "rtl/maindec.v", "tb/tb_maindec.v"
  tb_mem     = "rtl/imem.v", "rtl/dmem.v", "tb/tb_mem.v"
}
Write-Host "== Experiment 1: building blocks"
foreach ($n in $tests.Keys) {
  & $IV -g2005 -o "sim/out/$n.vvp" $tests[$n]
  Push-Location sim\out
  $o = & $VVP -n "$n.vvp"
  $o | Out-File "$n.log" -Encoding utf8
  Pop-Location
  Write-Host ("{0,-11} {1}" -f $n, ($o | Select-String "PASS|FAIL" | Select-Object -Last 1))
}
