# run_ex4.ps1 - Lab 8, Lab Exercise 4: register file and memories (simulation only, no FPGA part)
#   1. check question 1: tb_regfile with the write moved to the RISING edge
#      (a temporary copy sim/regfile_posedge.v is made; regfile.v itself is not changed)
#      -> logs/tb_regfile_posedge.log, logs/tb_regfile_posedge.vcd   (FAIL expected)
#   2. tb_regfile : x0 = 0, both read ports, write on the FALLING edge (half-cycle timing)
#   3. tb_mem     : imem holds riscvtest.txt, dmem writes only at the rising edge
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force logs, sim | Out-Null
Write-Output "--- check question 1: regfile written on posedge instead of negedge (FAIL expected) ---"
(Get-Content regfile.v) -replace 'negedge clk', 'posedge clk' | Set-Content -Encoding ascii sim/regfile_posedge.v
iverilog -g2005 -s tb_regfile -o sim/tb_regfile_posedge tb/tb_regfile.v sim/regfile_posedge.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_regfile_posedge | Tee-Object logs/tb_regfile_posedge.log }
Move-Item -Force logs/tb_regfile.vcd logs/tb_regfile_posedge.vcd
Write-Output "`n--- the real design ---"
iverilog -g2005 -s tb_regfile -o sim/tb_regfile tb/tb_regfile.v regfile.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_regfile | Tee-Object logs/tb_regfile.log }
iverilog -g2005 -s tb_mem -o sim/tb_mem tb/tb_mem.v imem.v dmem.v
if ($LASTEXITCODE -eq 0) { vvp -n sim/tb_mem | Tee-Object logs/tb_mem.log }
# waveforms: gtkwave logs/tb_regfile.vcd, logs/tb_mem.vcd, logs/tb_regfile_posedge.vcd
