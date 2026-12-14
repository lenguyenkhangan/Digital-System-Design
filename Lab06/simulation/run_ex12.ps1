# run_ex12.ps1 - Lab Exercise 12 (bne): lint, simulation + coverage, bug injection
#   usage (PowerShell, in this folder):   .\run_ex12.ps1 lint | sim | bug | all
#   DUT = ..\..\lab6_ex12\ex12.v (the same file compiled by Quartus for the board)
param([string]$what = "all")
$ErrorActionPreference = "Continue"
$root = $PSScriptRoot
$EX12 = (Resolve-Path "$root\..\..\lab6_ex12\ex12.v").Path
$PY   = "C:\Users\Ngan\Downloads\Emerging_learn\Lecture2\.uv-python\cpython-3.12.14-windows-x86_64-none\python.exe"
$TB   = "$root\tb\tb_ex12.v", "$root\tb\mips_monitor12.v"
$SIM  = "$root\sim_ex12"
# find Icarus Verilog even when it is not on PATH
if (-not (Get-Command iverilog -ErrorAction SilentlyContinue)) {
  foreach ($c in "$env:USERPROFILE\iverilog\bin", "$env:LOCALAPPDATA\iverilog\bin", "C:\iverilog\bin", "$env:ProgramFiles\iverilog\bin") {
    if (Test-Path "$c\iverilog.exe") { $env:PATH = "$c;$env:PATH"; break }
  }
}
if (-not (Get-Command iverilog -ErrorAction SilentlyContinue)) {
  Write-Host "iverilog not found: install Icarus Verilog (bleyer.org/icarus) and tick 'Add to PATH'" -ForegroundColor Red
  exit 1
}
New-Item -ItemType Directory -Force $SIM | Out-Null

function Invoke-Prog([string]$dut, [string]$prog, [string]$tag) {
  # run one program (folder prog\<prog>) on the CPU in $dut, print the log
  $d = "$SIM\$tag\$prog"
  New-Item -ItemType Directory -Force $d | Out-Null
  Copy-Item "$root\prog\$prog\memfile.dat","$root\prog\$prog\cpu_expected.tv","$root\prog\$prog\cpu_regs.tv","$root\prog\$prog\cpu_mem.tv" $d
  Push-Location $d
  & iverilog -g2005 -s tb_ex12 -o tb.vvp $TB $dut
  $out = & vvp -n tb.vvp +cov | Where-Object { $_ -notmatch "finish called|VCD info|^WARNING" }
  Pop-Location
  $out
}

if ($what -in "lint","all") {
  Write-Host "======== LINT  (ex12.v)" -ForegroundColor Cyan
  if (Get-Command verilator -ErrorAction SilentlyContinue) {
    Write-Host "> verilator --lint-only -Wall --top-module ex12 ex12.v"
    & verilator --lint-only -Wall --top-module ex12 $EX12
  } else {
    Write-Host "(verilator not installed on this PC -> iverilog -Wall used as the lint step)"
  }
  Write-Host "> iverilog -g2005 -Wall -s ex12 -o sim_ex12\lint.vvp ex12.v"
  $msg = @(& iverilog -g2005 -Wall -s ex12 -o "$SIM\lint.vvp" $EX12 2>&1 | ForEach-Object { "$_" })
  $msg | ForEach-Object { Write-Host $_ }
  $nw = @($msg | Where-Object { $_ -match "warning" }).Count
  $ne = @($msg | Where-Object { $_ -match "error" }).Count
  Write-Host "lint result: $ne errors, $nw warnings (exit code $LASTEXITCODE)"
}

if ($what -in "sim","all") {
  Write-Host "======== ASSEMBLE  (asm.py golden model, now with bne)" -ForegroundColor Cyan
  foreach ($p in "bne","ex12_all") {
    Write-Host -NoNewline "asm.py $p.asm : "; & $PY -I "$root\prog\asm.py" "$root\prog\$p.asm" "$root\prog\$p"
  }
  Write-Host "======== SIMULATION  tb_ex12 +cov  (DUT = ex12.v)" -ForegroundColor Cyan
  foreach ($p in "bne","ex12_all","main","rtype","memtest") {
    $kind = if ($p -in "bne","ex12_all") { "new bne program" } else { "old program" }
    Write-Host "---- $p ($kind)" -ForegroundColor Yellow
    Invoke-Prog $EX12 $p "ok"
  }
}

if ($what -in "bug","all") {
  Write-Host "======== BUG INJECTION  (3 bugs in the new bne logic)" -ForegroundColor Cyan
  $src = Get-Content $EX12 -Raw -Encoding Default
  $bugs = @(
    @{ n = "bug1"; d = "pcen uses (bne & zero) instead of (bne & ~zero)";
       a = "(bne & ~zero)";                         b = "(bne & zero)" },
    @{ n = "bug2"; d = "DECODE sends BNE to BEQEX (S8) instead of BNEEX (S12)";
       a = "BNE:     nextstate = BNEEX;";           b = "BNE:     nextstate = BEQEX;" },
    @{ n = "bug3"; d = "BNEEX ALUOp = 00 (add) instead of 01 (subtract)";
       a = "BNEEX:   controls = 16'b0000101000_00_01_01;"; b = "BNEEX:   controls = 16'b0000101000_00_01_00;" }
  )
  $rows = @()
  foreach ($bg in $bugs) {
    if (-not $src.Contains($bg.a)) { Write-Host "cannot inject $($bg.n): text not found"; continue }
    $f = "$SIM\ex12_$($bg.n).v"
    Set-Content $f ($src.Replace($bg.a, $bg.b)) -Encoding Default -NoNewline
    Write-Host "---- $($bg.n): $($bg.d)" -ForegroundColor Yellow
    Write-Host "     change: $($bg.a)  ->  $($bg.b)"
    foreach ($p in "bne","ex12_all","main") {
      $log  = Invoke-Prog $f $p $bg.n
      $last = ($log | Select-Object -Last 1)
      $asrt = @($log | Where-Object { $_ -cmatch "ASSERTION" }).Count
      $cov  = ($log | Where-Object { $_ -match "^new state S12" })
      Write-Host ("  {0,-9} -> {1}" -f $p, $last)
      $log | Where-Object { $_ -cmatch "ERROR|ASSERTION" } | Select-Object -First 3 | ForEach-Object { Write-Host "      $_" }
      if ($asrt) { Write-Host "      ($asrt assertion failures in mips_monitor12)" }
      if ($cov)  { Write-Host "      $cov" }
      $rows += [pscustomobject]@{ Bug = $bg.n; Program = $p; Result = $(if ($last -match "PASS") { "PASS (not found)" } else { "FAIL (found)" }); Assertions = $asrt }
    }
  }
  Write-Host "======== SUMMARY: which test found which bug" -ForegroundColor Cyan
  $rows | Format-Table -AutoSize | Out-String | Write-Host
}
