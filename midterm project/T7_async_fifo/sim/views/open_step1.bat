@echo off
rem Run "run_icarus.sh 1" first: it creates step1.vcd. gtkwave must be in PATH.
start "" gtkwave "%~dp0..\step1.vcd" "%~dp0step1.gtkw"
