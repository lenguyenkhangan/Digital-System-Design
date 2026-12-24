@echo off
rem Run "run_icarus.sh 2" first: it creates step2.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step2.vcd" "%~dp0step2.gtkw"
