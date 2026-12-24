@echo off
rem Run "run_icarus.sh 3" first: it creates step3.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step3.vcd" "%~dp0step3.gtkw"
