@echo off
rem Run "run_icarus.sh 6" first: it creates step6.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step6.vcd" "%~dp0step6.gtkw"
