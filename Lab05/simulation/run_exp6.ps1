# run_exp6.ps1 - Experiment 6: bne and ori (Icarus Verilog)
$IV  = "C:\Users\Ngan\iverilog\bin\iverilog.exe"
$VVP = "C:\Users\Ngan\iverilog\bin\vvp.exe"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force sim\out | Out-Null
Copy-Item prog\*.dat, prog\*_trace.tv sim\out -Force
function Run-Tb($name, $files) {
  & $IV -g2005 -o "sim/out/$name.vvp" $files
  Push-Location sim\out; & $VVP -n "$name.vvp" | Tee-Object "$name.log"; Pop-Location
}
Write-Host "== Experiment 6: tb_controller_x"
Run-Tb "tb_controller_x" @("exp6/maindec.v","exp6/aludec.v","exp6/controller.v","tb/tb_controller_x.v")
$EXT = "rtl/mux2.v","rtl/adder.v","rtl/sl2.v","exp6/immext.v","rtl/flopenr.v","rtl/regfile.v","rtl/alu.v",
       "exp6/aludec.v","exp6/maindec.v","exp6/controller.v","exp6/datapath.v","exp6/mips.v","rtl/imem.v","rtl/dmem.v","rtl/top.v"
foreach ($p in "test_ext","lab6_prog1","lab6_prog2","memfile") {
  Write-Host ""; Write-Host "== Experiment 6 (extended CPU): $p"
  Run-Tb "tb_topx_$p" (@('-Ptb_top.PROG=\"' + $p + '\"') + $EXT + "tb/tb_top.v")
}
$CPU = "rtl/mux2.v","rtl/adder.v","rtl/sl2.v","rtl/signext.v","rtl/flopenr.v","rtl/regfile.v","rtl/alu.v",
       "rtl/aludec.v","rtl/maindec.v","rtl/controller.v","rtl/datapath.v","rtl/mips.v","rtl/imem.v","rtl/dmem.v","rtl/top.v"
Write-Host ""; Write-Host "== the base processor (without Experiment 6) cannot run bne:"
Run-Tb "tb_top_base_lab6" (@('-Ptb_top.PROG=\"lab6_prog1\"') + $CPU + "tb/tb_top.v")
