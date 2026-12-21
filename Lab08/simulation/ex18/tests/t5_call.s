# t5_call.s - EXT test: bne loops + function call / return with jal / jalr
        addi sp, x0, 252        # stack pointer (top of data memory)
        addi a0, x0, 6          # argument n = 6
        jal  ra, sum            # call sum(6)  -> a0 = 21
        sw   a0, 0(x0)          # M[0] = 21
        addi a0, x0, 3          # second call with n = 3
        jal  ra, sum            # -> a0 = 6
        sw   a0, 4(x0)          # M[4] = 6
done:   beq  x0, x0, done
# sum(n) = n + (n-1) + ... + 1, result in a0
sum:    addi t0, x0, 0          # t0 = 0
sloop:  add  t0, t0, a0         # t0 = t0 + n
        addi a0, a0, -1         # n = n - 1
        bne  a0, x0, sloop      # loop while n != 0
        addi a0, t0, 0          # return value
        sw   ra, -4(sp)         # save the return address (a store of a jal result)
        lw   t1, -4(sp)         # reload it
        jalr x0, 0(t1)          # return (load-use stall before jalr)
