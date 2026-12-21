# run_ex17.ps1 - Lab Exercise 17: simulate the board wrapper cpu_board BEFORE programming the DE2
#   tb_board presses STEP 27 times and prints what the board will show after every press
#   (= Table H17.1), then reads x2, x9, Mem[100], Mem[96] through the debug ports -> "PASS tb_board"
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
$src = "cpu_board.v debounce.v riscv_dbg.v datapath_dbg.v regfile_dbg.v dmem_dbg.v imem_rom.v adder.v alu.v aludec.v controller.v extend.v flopenr.v flopenrc.v flopr.v floprc.v hazard.v maindec.v mux2.v mux3.v".Split(" ")
iverilog -g2005 -s tb_board -o sim/tb_board tb/tb_board.v @src
if ($LASTEXITCODE -ne 0) { exit }
Write-Host "`n===== tb_board: expected board display (expect PASS tb_board) =====" -ForegroundColor Cyan
vvp -n sim/tb_board | Tee-Object logs/tb_board.log
