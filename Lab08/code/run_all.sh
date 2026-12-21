#!/bin/sh
# run_all.sh - complete regression of the DSD lab "RISC-V pipelined processor"
#   run from the code/ directory:  sh run_all.sh
#   needs: iverilog/vvp, python3, riscv64-unknown-elf binutils (for the assembler)
cd "$(dirname "$0")"
mkdir -p sim logs
cp tests/riscvtest.txt riscvtest.txt            # default program of imem (MEMFILE)
cp fpga/riscvtest64.txt riscvtest64.txt
LIB=$(ls src/*.v | grep -v "riscv.v\|top.v")
CORE="$LIB src/riscv.v src/top.v"
pass=0; fail=0
result() { if grep -q "^PASS" "$1"; then pass=$((pass+1)); grep "^PASS" "$1" | sed 's/^/  /';
           else fail=$((fail+1)); echo "  FAIL  $1"; fi; }

echo "=== Lab 1-6: unit tests of the building blocks ==="
for t in tb_flops tb_mux tb_extend tb_alu tb_regfile tb_mem tb_decoders tb_controller tb_hazard; do
  iverilog -g2005 -Wall -s $t -o sim/$t tb/$t.v $CORE 2>/dev/null
  vvp -n sim/$t > logs/$t.log 2>&1; result logs/$t.log
done

echo "=== test programs: assemble + golden model ==="
for t in riscvtest riscvtest_nops riscvtest_fwd riscvtest_br t1_forward t2_lwstall t3_branch; do
  mkdir -p sim/$t; sh tools/asm.sh tests/$t.s sim/$t/prog.hex 2>/dev/null
  python3 tools/rvgold.py sim/$t/prog.hex sim/$t | sed 's/^/  /'
done
python3 tools/step_expect.py tests/riscvtest.txt | sed 's/^/  /'

echo "=== Lab 7-11: steps 1-5 (partial pipelines) ==="
for n in 1 2 3 4 5; do
  f=$(ls steps/step${n}_*.v)
  iverilog -g2005 -s tb_step$n -o sim/tb_step$n tb/tb_step$n.v $f $LIB
  vvp -n sim/tb_step$n > logs/tb_step$n.log 2>&1; result logs/tb_step$n.log
done

echo "=== Lab 12-15: steps 6-9, every core with every program ==="
iverilog -g2005 -DDUT=step6_top -s tb_top -o sim/tb_step6 tb/tb_top.v steps/step6_writeback.v $LIB
iverilog -g2005 -DDUT=step7_top -s tb_top -o sim/tb_step7 tb/tb_top.v steps/step7_forward.v steps/forward.v $LIB
iverilog -g2005 -DDUT=step8_top -s tb_top -o sim/tb_step8 tb/tb_top.v steps/step8_stall.v steps/hazard_ls.v steps/forward.v $LIB
iverilog -g2005 -s tb_top -o sim/tb_top tb/tb_top.v $CORE
printf "  %-16s %-8s %-8s %-8s %-8s\n" program step6 step7 step8 "step9(top)"
for t in riscvtest_nops riscvtest_fwd t1_forward riscvtest_br t2_lwstall riscvtest t3_branch; do
  line=$(printf "  %-16s" $t)
  for c in step6 step7 step8 top; do
    vvp -n sim/tb_$c +dir=sim/$t > logs/${c}_$t.log 2>&1
    if grep -q "^PASS" logs/${c}_$t.log; then line="$line PASS    "; else line="$line fail    "; fi
  done
  echo "$line"
done
for t in riscvtest t1_forward t2_lwstall t3_branch; do result logs/top_$t.log; done
vvp -n sim/tb_top +dir=sim/riscvtest +trace +vcd > logs/riscvtest_trace.log 2>&1
iverilog -g2005 -s testbench -o sim/testbench tb/testbench.v $CORE
vvp -n sim/testbench > logs/testbench.log 2>&1; grep "Simulation" logs/testbench.log | sed 's/^/  textbook testbench: /'

echo "=== Lab 16: constrained-random tests and mutation analysis ==="
python3 tools/rand_test.py 200 | tee logs/rand_test.log | sed 's/^/  /'
python3 tools/mutate.py > logs/mutate.log; tail -1 logs/mutate.log | sed 's/^/  /'

echo "=== Lab 17: FPGA wrapper ==="
FPGA="fpga/imem_rom.v fpga/debounce.v fpga/hex7seg.v fpga/regfile_dbg.v fpga/dmem_dbg.v fpga/datapath_dbg.v fpga/riscv_dbg.v fpga/cpu_board.v"
FLIB=$(ls src/*.v | grep -v "riscv.v\|top.v\|regfile.v\|dmem.v\|datapath.v\|imem.v")
iverilog -g2005 -s tb_board -o sim/tb_board tb/tb_board.v $FPGA $FLIB
vvp -n sim/tb_board > logs/tb_board.log 2>&1; result logs/tb_board.log

iverilog -g2005 -s tb_demos -o sim/tb_demos tb/tb_demos.v fpga/lab_demos.v $LIB
vvp -n sim/tb_demos > logs/tb_demos.log 2>&1; result logs/tb_demos.log

echo "=== Lab 18: extension bne / jalr ==="
EXT="$(ls src/*.v | grep -v 'maindec.v\|controller.v\|datapath.v\|riscv.v') ext/maindec.v ext/controller.v ext/datapath.v ext/riscv.v"
iverilog -g2005 -s tb_top -o sim/tb_ext tb/tb_top.v $EXT
for t in t4_bne t5_call; do
  mkdir -p sim/ext_$t; sh tools/asm.sh tests_ext/$t.s sim/ext_$t/prog.hex 2>/dev/null
  python3 tools/rvgold.py sim/ext_$t/prog.hex sim/ext_$t --ext > /dev/null
done
for t in riscvtest t1_forward t2_lwstall t3_branch; do
  mkdir -p sim/ext_$t; cp sim/$t/prog.hex sim/ext_$t/; python3 tools/rvgold.py sim/ext_$t/prog.hex sim/ext_$t --ext > /dev/null
done
for t in riscvtest t1_forward t2_lwstall t3_branch t4_bne t5_call; do
  vvp -n sim/tb_ext +dir=sim/ext_$t > logs/ext_$t.log 2>&1; result logs/ext_$t.log
done
echo "=== summary: $pass PASS, $fail FAIL ==="
