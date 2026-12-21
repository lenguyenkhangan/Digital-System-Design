# t6_jalr.s - own test (ex18, check question 3): kills mutants X3 and X4 that t5_call leaves alive
#   X3: jalr rd != x0 must write PC+4        X4: the jalr target must have bit 0 cleared
#   imem ignores address bit 0, so a wrong odd PC fetches the right word: a jal inside the
#   function makes the PC visible (t2 = PC + 4).
        addi t1, x0, 20         # t1 = address of f (0x14)
        jalr ra, 1(t1)          # call f: target (20 + 1) & ~1 = 20, ra = 8
        sw   ra, 0(x0)          # [0] = 8          (X3: ra not written -> 0)
        sw   t2, 4(x0)          # [4] = 0x18       (X4: PC odd -> 0x19)
done:   beq  x0, x0, done
f:      jal  t2, fret           # t2 = PC + 4 = 0x18
fret:   addi a0, x0, 7          # a0 = 7
        jalr x0, 0(ra)          # return
