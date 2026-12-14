# lab12_faults.ps1 - Lab 7, Lab Exercise 12: fault injection (replaces ./lab12_faults.sh on Windows)
#   Each fault is a one-line change made in a copy (sim\fault); the real design is never changed.
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim\fault | Out-Null
$files = "flopr.v","flopenr.v","floprc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v","alu.v","maindec.v","aludec.v","imem.v","dmem.v","controller.v","datapath.v","mips.v","top.v"
$progs = "mipstest","forward","loaduse","t1_forward","t2_lwstall","t3_branch","t4_program","t5_mine"
foreach ($p in $progs) { py -I prog/mipsgold.py prog/$p.asm sim/$p | Out-Null }
function Test-Fault($name, $file, $old, $new) {
  foreach ($f in "hazard.v","regfile.v","flopenrc.v") { Copy-Item $f sim\fault\$f }
  $txt = [IO.File]::ReadAllText("$PSScriptRoot\sim\fault\$file")
  $mod = [regex]::Replace($txt, $old, $new)
  if ($name -notlike "none*" -and $mod -eq $txt) { "  (fault $name did not change $file)" }
  [IO.File]::WriteAllText("$PSScriptRoot\sim\fault\$file", $mod)
  iverilog -g2005 -DLAB11 -o sim/fault/sim tb/tb_lab.v @files sim/fault/hazard.v sim/fault/regfile.v sim/fault/flopenrc.v
  if ($LASTEXITCODE -ne 0) { "  compile error for $name"; return }
  $r = foreach ($p in $progs) { if (vvp -n sim/fault/sim +dir=sim/$p | Select-String "^PASS") { "pass" } else { "FAIL" } }
  "{0,-46}{1}" -f $name, (($r | % { "{0,-11}" -f $_ }) -join "")
}
"{0,-46}{1}" -f "fault", (($progs | % { "{0,-11}" -f $_.Split('_')[0] }) -join "")
Test-Fault "none (correct design)"                       hazard.v  'xyz_no_match' ''
Test-Fault "F1 ForwardAE: Writeback before Memory"       hazard.v  '\(\(rsE != 0\) & \(rsE == WriteRegM\) & RegWriteM\) ForwardAE = 2''b10;' '((rsE != 0) & (rsE == WriteRegW) & RegWriteW) ForwardAE = 2''b01; else if ((rsE != 0) & (rsE == WriteRegM) & RegWriteM) ForwardAE = 2''b10;'
Test-Fault "F2 no (rtE != 0) test in ForwardBE"          hazard.v  'if      \(\(rtE != 0\) & ' 'if      ('
Test-Fault "F3 lwstall uses RegWriteE, not MemtoRegE"    hazard.v  '\(\(rsD == rtE\) \| \(rtD == rtE\)\) & MemtoRegE' '((rsD == rtE) | (rtD == rtE)) & RegWriteE'
Test-Fault "F4 no FlushE on a stall"                     hazard.v  'assign FlushE = lwstall \| branchstall;' 'assign FlushE = 1''b0;'
Test-Fault "F5 branch stall ignores loads in Memory"     hazard.v  '\|\s*\r?\n\s*BranchD & MemtoRegM[^;]*;' ';'
Test-Fault "F6 ForwardAD always 0"                       hazard.v  'assign ForwardAD = [^;]*;' 'assign ForwardAD = 1''b0;'
Test-Fault "F7 FlushD only for branches, not for j"      hazard.v  'assign FlushD = PCSrcD \| JumpD;' 'assign FlushD = PCSrcD;'
Test-Fault "F8 register file writes on the rising edge"  regfile.v 'negedge clk' 'posedge clk'
Test-Fault "F9 flopenrc: clear has priority over enable" flopenrc.v 'else if \(en\)' 'else if (clear) q <= 0; else if (en)'
Test-Fault "F10 ForwardBD uses rsD instead of rtD"       hazard.v  'assign ForwardBD = \(rtD != 0\) & \(rtD == WriteRegM\)' 'assign ForwardBD = (rsD != 0) & (rsD == WriteRegM)'
