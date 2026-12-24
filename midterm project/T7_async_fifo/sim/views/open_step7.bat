@echo off
rem Run "run_icarus.sh 7" first: it creates step7.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step7.vcd" "%~dp0step7.gtkw"
