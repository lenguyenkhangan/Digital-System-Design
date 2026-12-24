# nonops.asm - nohazard.asm (Lab Exercise 8) with its 8 nops removed.
# It is run on the final processor (Lab Exercise 11) to measure the real cycle count.
        addi $1, $0, 5        # $1 = 5
        addi $2, $0, 12       # $2 = 12
        addi $3, $0, 100      # $3 = 100 (base address)
        add  $4, $1, $2       # $4 = 17
        sub  $5, $2, $1       # $5 = 7
        slt  $6, $1, $2       # $6 = 1
        and  $7, $4, $5       # $7 = 1
        or   $8, $4, $5       # $8 = 23
        sw   $4, 0($3)        # [100] = 17
        sw   $8, 4($3)        # [104] = 23
        lw   $9, 0($3)        # $9 = 17
        add  $10, $9, $6      # needs $9 at once: one load-use stall
        sw   $10, 8($3)       # [108] = 18
