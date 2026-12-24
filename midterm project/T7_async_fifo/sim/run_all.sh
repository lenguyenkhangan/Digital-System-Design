#!/bin/bash
# Runs the extra runs of extra.cfg, then every step of steps.cfg (Icarus). Logs in ../logs
cd "$(dirname "$0")"; mkdir -p ../logs
if [ -f extra.cfg ]; then
  grep -v '^#' extra.cfg | while IFS='|' read -r name tool step args; do
    [ -z "$name" ] && continue
    if [ "$tool" = verilator ] && ! command -v verilator > /dev/null; then continue; fi
    ./run_$tool.sh $step $args > ../logs/$name.log 2>&1
    [ -f step$step.vcd ] && cp step$step.vcd $name.vcd
    echo "$name: $(grep -h -m1 -E '\*\*\*|Assertion failed' ../logs/$name.log)"
  done
fi
for s in $(grep -v '^#' steps.cfg | cut -d'|' -f1); do
  ./run_icarus.sh $s > ../logs/step$s.log 2>&1; echo "step$s: $(grep -h '\*\*\*' ../logs/step$s.log | tail -1)"
done
