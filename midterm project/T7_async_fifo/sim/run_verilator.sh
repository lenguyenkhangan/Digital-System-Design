#!/bin/bash
# Usage: ./run_verilator.sh <step> [-DNAME=value ...]    Verilator 5.x; adds the SVA files of steps.cfg
set -e
cd "$(dirname "$0")"
STEP=$1; shift || true
LINE=$(grep -v '^#' steps.cfg | awk -F'|' -v s="$STEP" '$1==s')
[ -n "$LINE" ] || { echo "usage: $0 <step> [defines]"; exit 1; }
TOP=$(echo "$LINE" | cut -d'|' -f2); SRC=$(echo "$LINE" | cut -d'|' -f3); SVA=$(echo "$LINE" | cut -d'|' -f4)
FILES=""; for f in $SVA $SRC; do FILES="$FILES ../$f"; done
DEFS=""; for a in "$@"; do DEFS="$DEFS ${a/-D/+define+}"; done
verilator --binary --timing --assert --trace -Wno-fatal -Wno-lint -Wno-style -Wno-MULTIDRIVEN \
  --timescale 1ns/1ps -I../tb -I../rtl +define+SVA $DEFS --top-module $TOP -Mdir obj_$TOP $FILES \
  > build_$TOP.log 2>&1 || { cat build_$TOP.log; exit 1; }
./obj_$TOP/V$TOP
