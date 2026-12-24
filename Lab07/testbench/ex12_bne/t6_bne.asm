# t6_bne.asm - test of the new instruction bne
main:  addi $2, $0, 3        # loop counter
       addi $3, $0, 0        # sum
loop:  add  $3, $3, $2       # 3 + 2 + 1 = 6
       addi $2, $2, -1
       bne  $2, $0, loop     # taken twice, backwards; needs a branch stall
       addi $4, $0, 6
       addi $5, $0, 1        # one instruction between writer and bne
       bne  $3, $4, bad      # equal: not taken
       sw   $3, 80($0)       # Mem[80] = 6
       lw   $6, 80($0)
       bne  $6, $0, good     # after lw: two stalls, then taken
bad:   addi $5, $0, 99       # must never run
good:  bne  $5, $0, end      # taken forwards
       addi $5, $0, 98       # must never run
end:   add  $7, $5, $6       # 1 + 6 = 7
       sw   $7, 84($0)       # Mem[84] = 7
done:  j    done
