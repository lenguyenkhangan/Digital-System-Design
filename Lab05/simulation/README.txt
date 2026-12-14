DSD Lab 8 - Single-cycle MIPS processor - student files
1. Read the manual DSD_Lab8.docx.
2. Complete every '// TODO' in rtl/ (Experiments 1-3), board/lab8_top.v (Experiment 5) and exp6/ (Experiment 6).
3. Run:  sh sim/run_all.sh     (needs Icarus Verilog; Python 3 for prog/mipsasm.py)
   Every line must end with PASS. Waveforms (*.vcd) and logs are written to sim/out/.
4. New test programs:  cd prog && python3 mipsasm.py myprog.asm
Quartus: device EP4CE115F29C7, top lab8_top, files rtl/ (not top.v, fetch.v, flopr.v), board/*.v, board/lab8.sdc,
copy prog/memfile.dat and prog/fib.dat into the Quartus project folder, import DE2_115_pin_assignments.csv.
