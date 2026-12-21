#!/usr/bin/env python3
"""asm.py prog.s out.hex : tiny RV32I assembler for the lab programs
(replaces tools/asm.sh, which needs the riscv64-unknown-elf toolchain).
Supports: add sub and or slt  addi andi ori slti  lw sw  beq bne  jal jalr  nop, labels, # comments.
(ex18: jalr rd, imm(rs1) and the ABI register names zero ra sp gp tp t0-t6 s0-s11 a0-a7 fp)"""
import sys, re

R = {"add": (0, 0), "sub": (0, 0x20), "and": (7, 0), "or": (6, 0), "slt": (2, 0)}
I = {"addi": 0, "andi": 7, "ori": 6, "slti": 2}
B = {"beq": 0, "bne": 1}

ABI = {"zero": 0, "ra": 1, "sp": 2, "gp": 3, "tp": 4, "t0": 5, "t1": 6, "t2": 7, "s0": 8, "fp": 8, "s1": 9,
       "t3": 28, "t4": 29, "t5": 30, "t6": 31}
ABI.update({"a%d" % i: 10 + i for i in range(8)}); ABI.update({"s%d" % i: 16 + i for i in range(2, 12)})

def reg(s):
    s = s.strip()
    if s in ABI: return ABI[s]
    assert s[0] == "x", s
    return int(s[1:])

def num(s):
    return int(s.strip(), 0)

def parse(path):
    lines, labels, pc = [], {}, 0
    for raw in open(path):
        t = raw.split("#")[0].strip()
        while ":" in t:
            lab, t = t.split(":", 1)
            labels[lab.strip()] = pc
            t = t.strip()
        if t:
            lines.append((pc, t)); pc += 4
    return lines, labels

def enc(pc, t, labels):
    m = t.split(None, 1); op = m[0]; a = [x.strip() for x in m[1].split(",")] if len(m) > 1 else []
    if op == "nop": return 0x13
    if op in R:
        f3, f7 = R[op]; rd, r1, r2 = map(reg, a)
        return (f7 << 25) | (r2 << 20) | (r1 << 15) | (f3 << 12) | (rd << 7) | 0x33
    if op in I:
        rd, r1 = reg(a[0]), reg(a[1]); im = num(a[2]) & 0xFFF
        return (im << 20) | (r1 << 15) | (I[op] << 12) | (rd << 7) | 0x13
    if op in ("lw", "sw"):
        mm = re.match(r"(.+)\((\w+)\)", a[1]); im = num(mm.group(1)) & 0xFFF; r1 = reg(mm.group(2))
        if op == "lw":
            return (im << 20) | (r1 << 15) | (2 << 12) | (reg(a[0]) << 7) | 0x03
        r2 = reg(a[0])
        return ((im >> 5) << 25) | (r2 << 20) | (r1 << 15) | (2 << 12) | ((im & 31) << 7) | 0x23
    if op == "jalr":                                   # jalr rd, imm(rs1)   (I-type, op 1100111)
        mm = re.match(r"(.+)\((\w+)\)", a[1]); im = num(mm.group(1)) & 0xFFF; r1 = reg(mm.group(2))
        return (im << 20) | (r1 << 15) | (0 << 12) | (reg(a[0]) << 7) | 0x67
    if op in B:
        r1, r2 = reg(a[0]), reg(a[1]); off = (labels[a[2]] - pc) & 0x1FFF
        return (((off >> 12) & 1) << 31) | (((off >> 5) & 63) << 25) | (r2 << 20) | (r1 << 15) | \
               (B[op] << 12) | (((off >> 1) & 15) << 8) | (((off >> 11) & 1) << 7) | 0x63
    if op == "jal":
        rd = reg(a[0]); off = (labels[a[1]] - pc) & 0x1FFFFF
        return (((off >> 20) & 1) << 31) | (((off >> 1) & 1023) << 21) | (((off >> 11) & 1) << 20) | \
               (((off >> 12) & 255) << 12) | (rd << 7) | 0x6F
    raise ValueError("unknown instruction: " + t)

lines, labels = parse(sys.argv[1])
with open(sys.argv[2], "w") as f:
    for pc, t in lines:
        f.write("%08x\n" % enc(pc, t, labels))
