#!/usr/bin/env python3
"""mutate_ext.py - check question 3 of Lab Exercise 18: own mutants of the extension (bne / jalr)

usage:  python tools/mutate_ext.py
Each mutant is a copy of the extended processor (src/ + ext/) with ONE error in the new logic;
it is run on the six system tests (sim/ext_*).  A mutant is KILLED when at least one test fails.
"""
import subprocess, shutil, os

MUTANTS = [
 ("X1", "bne decoded as beq (BneD = 0)",              "controller.v",
        "assign BneD  = funct3D[0];", "assign BneD  = 1'b0;"),
 ("X2", "jalr jumps to the branch target PC + imm",   "datapath.v",
        "jalrmux(BranchTargetE, {ALUResultE[31:1], 1'b0}, JalrE, PCTargetE)",
        "jalrmux(BranchTargetE, {ALUResultE[31:1], 1'b0}, 1'b0, PCTargetE)"),
 ("X3", "jalr does not write PC + 4 (RegWrite = 0)",  "maindec.v",
        "7'b1100111: controls = 11'b1_00_1_0_10_0_00_1;", "7'b1100111: controls = 11'b0_00_1_0_10_0_00_1;"),
 ("X4", "jalr target bit 0 not cleared",              "datapath.v",
        "{ALUResultE[31:1], 1'b0}", "ALUResultE"),
]
TESTS = ["riscvtest", "t1_forward", "t2_lwstall", "t3_branch", "t4_bne", "t5_call", "t6_jalr"]

def run(cmd):
    return subprocess.run(cmd, capture_output=True, text=True).stdout

os.makedirs("sim/mutx", exist_ok=True)
print("%-3s %-44s %s" % ("", "design error (extension)", "first system test that fails"))
killed = 0
for mid, desc, fn, old, new in MUTANTS:
    d = "sim/mutx/src"
    shutil.rmtree(d, ignore_errors=True); shutil.copytree("src", d)
    for f in os.listdir("ext"): shutil.copy(os.path.join("ext", f), d)
    s = open(os.path.join(d, fn)).read()
    assert old in s, (mid, "pattern not found")
    open(os.path.join(d, fn), "w").write(s.replace(old, new, 1))
    files = sorted(os.path.join(d, f) for f in os.listdir(d) if f.endswith(".v") and f != "top.v") + [os.path.join(d, "top.v")]
    run(["iverilog", "-g2005", "-s", "tb_top", "-o", "sim/mutx/tb_top", "tb/tb_top.v"] + files)
    who = None
    for t in TESTS:
        if "PASS" not in run(["vvp", "-n", "sim/mutx/tb_top", "+dir=sim/ext_" + t]): who = "ext_" + t; break
    killed += who is not None
    print("%-3s %-44s %s" % (mid, desc, who or "-- alive --"))
print("killed: %d of %d" % (killed, len(MUTANTS)))
