#!/usr/bin/env python3
"""part_c.py - Lab Exercise 16, Part C (your own fault injection), questions 1 and 2

  C1: hazard.v, ForwardAE = 2'b10 (Memory) replaced by 2'b00  (= mutant M1)
      -> run tb_top on riscvtest and t1_forward and the textbook testbench; compare the reports
  C2: hazard.v, "| (Rs2D == RdE)" removed from the stall condition  (= mutant M6)
      -> which programs detect the error?  (4 directed programs + 200 random programs)
The original src/ is never changed: every mutant is a copy in sim/partc/<name>/src.
Questions 3 and 4 (M13 and M16):  python tools/mutate.py --improved
"""
import subprocess, shutil, os, sys

def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    return r.stdout

def mutant(name, old, new):
    d = "sim/partc/%s/src" % name
    shutil.rmtree(d, ignore_errors=True); shutil.copytree("src", d)
    s = open(d + "/hazard.v").read()
    assert old in s, "pattern not found"
    open(d + "/hazard.v", "w").write(s.replace(old, new, 1))
    files = sorted(os.path.join(d, f) for f in os.listdir(d) if f.endswith(".v"))
    run(["iverilog", "-g2005", "-s", "tb_top", "-o", "sim/partc/%s/tb_top" % name, "tb/tb_top.v"] + files)
    run(["iverilog", "-g2005", "-s", "testbench", "-o", "sim/partc/%s/testbench" % name, "tb/testbench.v"] + files)
    return "sim/partc/%s/" % name

def report(out):
    return "\n".join("    " + l for l in out.splitlines()
                     if l.startswith(("ERROR", "  ", "PASS", "FAIL", "Simulation", "TIMEOUT")) and "WARNING" not in l)

os.makedirs("sim/partc", exist_ok=True)

print("=" * 78)
print("C1: ForwardAE = 2'b10 (forward from Memory) replaced by 2'b00")
print("=" * 78)
m = mutant("c1_nofwdM", "if      ((Rs1E == RdM) & RegWriteM) ForwardAE = 2'b10;",
                        "if      ((Rs1E == RdM) & RegWriteM) ForwardAE = 2'b00;")
for p in ["riscvtest", "t1_forward"]:
    print("\n--- tb_top +dir=sim/%s" % p)
    print(report(run(["vvp", "-n", m + "tb_top", "+dir=sim/" + p])))
print("\n--- textbook testbench (tb/testbench.v)")
print(report(run(["vvp", "-n", m + "testbench"])))

print("\n" + "=" * 78)
print("C2: '| (Rs2D == RdE)' removed from the stall condition (stall checks only rs1)")
print("=" * 78)
m = mutant("c2_stallrs1", "((Rs1D == RdE) | (Rs2D == RdE))", "(Rs1D == RdE)")
for p in ["riscvtest", "t1_forward", "t2_lwstall", "t3_branch", "t6_m16"]:
    out = run(["vvp", "-n", m + "tb_top", "+dir=sim/" + p])
    first = [l for l in out.splitlines() if l.startswith("ERROR")][:1]
    print("  %-12s %s  %s" % (p, "PASS  " if "PASS" in out else "FAIL  ", first[0] if first else ""))
out = run(["vvp", "-n", m + "testbench"]).strip().splitlines()
print("  %-12s %s" % ("textbook", [l for l in out if "Simulation" in l or "TIMEOUT" in l][0]))
nf = []
for seed in range(200):
    d = "sim/rand/r%03d" % seed
    if os.path.exists(d) and "PASS" not in run(["vvp", "-n", m + "tb_top", "+dir=" + d]):
        nf.append("r%03d" % seed)
print("  random      %d of 200 programs FAIL: %s" % (len(nf), " ".join(nf[:12]) + (" ..." if len(nf) > 12 else "")))
