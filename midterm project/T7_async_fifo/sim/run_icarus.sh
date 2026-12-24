#!/bin/bash
# Usage: ./run_icarus.sh <step> [-DNAME=value ...]      file lists are in steps.cfg
set -e
cd "$(dirname "$0")"
STEP=$1; shift || true
LINE=$(grep -v '^#' steps.cfg | awk -F'|' -v s="$STEP" '$1==s')
[ -n "$LINE" ] || { echo "usage: $0 <step> [defines]   steps: $(grep -v '^#' steps.cfg | cut -d'|' -f1 | tr '\n' ' ')"; exit 1; }
TOP=$(echo "$LINE" | cut -d'|' -f2); SRC=$(echo "$LINE" | cut -d'|' -f3)
FILES=""; for f in $SRC; do FILES="$FILES ../$f"; done
rm -f step$STEP.vvp
iverilog -g2012 -Wall -Wno-timescale -Wno-implicit-dimensions -I../tb -I../rtl -s $TOP -o step$STEP.vvp "$@" $FILES
vvp -n step$STEP.vvp
