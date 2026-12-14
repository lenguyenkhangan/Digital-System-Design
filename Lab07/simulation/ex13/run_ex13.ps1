# run_ex13.ps1 - Lab 7, Lab Exercise 13: simulate the board wrapper before programming the DE2
Set-Location $PSScriptRoot
$env:Path = "C:\Users\Ngan\iverilog\bin;$env:Path"
New-Item -ItemType Directory -Force sim | Out-Null
$files = "cpu_board.v","mips_dbg.v","datapath_dbg.v","regfile_dbg.v","dmem_dbg.v","debounce.v","hex7seg.v","controller.v","hazard.v","maindec.v","aludec.v","alu.v","imem.v","flopr.v","flopenr.v","floprc.v","flopenrc.v","mux2.v","mux3.v","adder.v","sl2.v","signext.v","eqcmp.v"
"=== 1. tb_cpu_board (code pack testbench, = ./run_lab.sh 13) ==="
iverilog -g2005 -o sim/tb_cpu_board tb/tb_cpu_board.v @files; if ($LASTEXITCODE -ne 0) { exit 1 }
vvp -n sim/tb_cpu_board | Select-String -NotMatch "VCD info|finish"
"=== 2. tb_lab7_ex13 (DE2 top level: decodes HEX7..HEX0 and LEDs) ==="
iverilog -g2005 -o sim/tb_lab7_ex13 tb/tb_lab7_ex13.v lab7_ex13.v @files; if ($LASTEXITCODE -ne 0) { exit 1 }
vvp -n sim/tb_lab7_ex13 | Select-String -NotMatch "VCD info|finish"
