# sum.asm - own test program of Lab 6, Exercise 10: 4 + 3 + 2 + 1 = 10
main:   addi $2, $0, 4        # $2 = loop counter = 4
        addi $3, $0, 0        # $3 = sum = 0
loop:   add  $3, $3, $2       # $3 += $2
        addi $2, $2, -1       # $2 -= 1
        beq  $2, $0, done     # leave the loop when $2 = 0
        j    loop
done:   sw   $3, 84($0)       # mem[84] = 10
        lw   $4, 84($0)       # $4 = 10
