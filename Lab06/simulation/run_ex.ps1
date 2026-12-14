# run_ex.ps1 - Windows version of run_lab.sh:   .\run_ex.ps1 1     (Lab Exercise 1)
param([string]$n = "1")
$IV  = "C:\Users\Ngan\iverilog\bin\iverilog.exe"
$VVP = "C:\Users\Ngan\iverilog\bin\vvp.exe"
Set-Location "$PSScriptRoot\sim"
Copy-Item ..\prog\main\memfile.dat, ..\prog\main\cpu_expected.tv, ..\prog\main\cpu_regs.tv, ..\prog\main\cpu_mem.tv, ..\tb\alu.tv . -Force
$S="../src"; $F="../fpga"; $T="../tb"
$CORE = "$S/flopr.v","$S/flopenr.v","$S/mux2.v","$S/mux3.v","$S/mux4.v","$S/sl2.v","$S/signext.v","$S/alu.v","$S/aludec.v","$S/regfile.v","$S/mem.v"
function Run-Tb($tb, $files) {
  Write-Host "---- $tb"
  & $IV -I $T -o "$tb.vvp" "$T/$tb.v" $files
  if ($LASTEXITCODE -eq 0) { & $VVP -n "$tb.vvp" | Where-Object { $_ -notmatch "VCD info|finish called|WARNING" } | Tee-Object "$tb.log" }
}
switch ($n) {
  "1"  { Run-Tb tb_mux2 @("$S/mux2.v"); Run-Tb tb_mux3 @("$S/mux3.v"); Run-Tb tb_mux4 @("$S/mux4.v")
         Run-Tb tb_signext_sl2 @("$S/signext.v","$S/sl2.v") }
  "2"  { Run-Tb tb_flopr @("$S/flopr.v"); Run-Tb tb_flopenr @("$S/flopenr.v") }
  "3"  { Run-Tb tb_alu @("$S/alu.v"); Run-Tb tb_aludec @("$S/aludec.v") }
  "4"  { Run-Tb tb_regfile @("$S/regfile.v") }
  "5"  { Run-Tb tb_mem @("$S/mem.v") }
  "6"  { Run-Tb tb_dp_fetch (@("$S/dp_fetch.v") + $CORE) }
  "7"  { Run-Tb tb_dp_rtype (@("$S/dp_rtype.v") + $CORE) }
  "8"  { Run-Tb tb_dp_mem (@("$S/dp_mem.v") + $CORE); Run-Tb tb_dp_full (@("$S/datapath.v") + $CORE) }
  "9"  { Run-Tb tb_maindec_manual @("$S/maindec.v"); Run-Tb tb_maindec @("$S/maindec.v")
         Run-Tb tb_controller @("$S/controller.v","$S/maindec.v","$S/aludec.v") }
  "10" { Run-Tb tb_top_manual (@("$S/top.v","$S/mips.v","$S/controller.v","$S/maindec.v","$S/datapath.v") + $CORE)
         Run-Tb tb_top (@("$T/mips_monitor.v","$S/top.v","$S/mips.v","$S/controller.v","$S/maindec.v","$S/datapath.v") + $CORE) }
  "11" { Run-Tb tb_lab_demos @("$F/lab_demos.v","$S/mux4.v","$S/flopenr.v","$S/alu.v","$S/regfile.v","$S/mem.v","$S/maindec.v")
         Run-Tb tb_cpu_board (@("$F/cpu_board.v","$F/mips_dbg.v","$F/datapath_dbg.v","$F/regfile_dbg.v","$F/mem_dbg.v","$F/debounce.v","$S/maindec.v") + $CORE) }
}
