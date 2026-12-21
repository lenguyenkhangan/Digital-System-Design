addi x1, x0, 19
addi x2, x0, 29
addi x3, x0, 8
addi x4, x0, 24
addi x5, x0, -28
addi x6, x0, 13
sw x3, 0(x0)
sw x2, 4(x0)
sw x3, 8(x0)
sw x2, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
lw x6, 8(x0)
or x6, x6, x1
slti x5, x5, -24
add x6, x6, x2
and x3, x4, x4
jal x5, L0
addi x5, x0, 111
L0:
slt x3, x5, x1
sw x1, 12(x0)
add x1, x2, x2
jal x5, L1
addi x3, x0, 111
L1:
jal x6, L2
addi x3, x0, 111
L2:
sw x3, 16(x0)
lw x5, 12(x0)
jal x3, L3
addi x4, x0, 111
L3:
ori x1, x4, 28
sw x6, 12(x0)
lw x1, 20(x0)
lw x2, 8(x0)
sw x5, 12(x0)
addi x3, x2, 58
beq x5, x6, L4
addi x5, x1, 8
addi x1, x6, 5
L4:
slt x3, x3, x1
beq x1, x2, L5
L5:
beq x3, x1, L6
addi x3, x5, 9
L6:
add x4, x6, x1
and x2, x4, x6
and x2, x3, x3
slt x4, x3, x4
or x2, x2, x3
or x4, x2, x6
beq x6, x1, L7
addi x4, x5, 1
L7:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
