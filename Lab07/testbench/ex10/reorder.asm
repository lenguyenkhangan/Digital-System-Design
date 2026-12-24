# reorder.asm - loaduse.asm (Lab Exercise 10): the instructions after lw $4 are
# put in another order, so that this part needs no stall (check question 3).
        addi $1, $0, 40
        addi $2, $0, 123
        sw   $2, 0($1)        # [40] = 123
        addi $3, $0, -5
        sw   $3, 4($1)        # [44] = -5
        lw   $4, 0($1)        # $4 = 123
        lw   $6, 4($1)        # $6 = -5
        add  $5, $4, $4       # two after lw $4: forward from Writeback, no stall
        addi $7, $0, 1
        add  $8, $6, $7       # three after lw $6: register file, no stall
