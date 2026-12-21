# t4_bne.s - EXT test: bne in a counting loop (1 + 2 + ... + 10 = 55)
        addi x1, x0, 0          # sum
        addi x2, x0, 1          # i
        addi x3, x0, 11         # limit
loop:   add  x1, x1, x2         # sum = sum + i
        addi x2, x2, 1          # i = i + 1
        bne  x2, x3, loop       # taken 9 times, falls through once
        sw   x1, 0(x0)          # [0] = 55
        bne  x1, x1, bad        # never taken
        beq  x1, x1, good       # taken
bad:    sw   x0, 0(x0)          # never executed
good:   sw   x2, 4(x0)          # [4] = 11
done:   beq  x0, x0, done
