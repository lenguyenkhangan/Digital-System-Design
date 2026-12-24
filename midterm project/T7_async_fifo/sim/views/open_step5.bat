@echo off
rem Run "run_icarus.sh 5" first: it creates step5.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step5.vcd" "%~dp0step5.gtkw"
