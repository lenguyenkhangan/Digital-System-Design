@echo off
rem Run "run_icarus.sh 4" first: it creates step4.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step4.vcd" "%~dp0step4.gtkw"
