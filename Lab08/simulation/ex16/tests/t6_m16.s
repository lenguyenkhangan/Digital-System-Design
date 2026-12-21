# t6_m16.s - kills mutant M16 (B-type immediate bit 11 lost)  (Home Exercise 16, question 4)
#   A BACKWARD branch has a negative offset, so imm[11] = 1 (for -8: imm = 0x1FF8).
#   M16 turns -8 into -8 - 2048: the PC jumps 2056 bytes back.  imem uses only a[7:2], and
#   2048 is a multiple of 256, so the SAME instructions are fetched - the error is invisible
#   until an instruction makes the PC visible: jal writes PC+4 into a register.
        addi x1, x0, 2          # x1 = loop counter
loop:   addi x1, x1, -1         # x1 = 1, then 0
        beq  x1, x0, out        # forward branch (taken in the 2nd iteration)
        beq  x0, x0, loop       # BACKWARD taken branch: offset -8, imm[11] = 1
out:    jal  x2, next           # x2 = PC+4 = 0x14 (with M16: 0xfffff814)
next:   sw   x2, 0(x0)          # [0] = 0x14
done:   beq  x0, x0, done
