#!/bin/bash
# Questa / ModelSim (also Questa-Intel FPGA Starter Edition installed with Quartus)
# Usage: ./run_questa.sh <step> [+define+NAME=value ...]     add -gui as last argument for the wave window
cd "$(dirname "$0")"
STEP=$1; shift
LINE=$(grep -v '^#' steps.cfg | awk -F'|' -v s="$STEP" '$1==s')
TOP=$(echo "$LINE" | cut -d'|' -f2); SRC=$(echo "$LINE" | cut -d'|' -f3); SVA=$(echo "$LINE" | cut -d'|' -f4)
FILES=""; for f in $SVA $SRC; do FILES="$FILES ../$f"; done
DEF=""; [ -n "$SVA" ] && DEF="+define+SVA"
vlib work > /dev/null
vlog -sv +incdir+../tb +incdir+../rtl $DEF $FILES "$@" || exit 1
vsim -c -voptargs=+acc work.$TOP -do "run -all; quit -f"
