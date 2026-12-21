addi x1, x0, -14
addi x2, x0, -27
addi x3, x0, 44
addi x4, x0, 50
addi x5, x0, 18
addi x6, x0, 35
sw x5, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
slt x3, x2, x4
add x6, x3, x4
lw x3, 28(x0)
or x5, x5, x6
beq x1, x2, L0
L0:
jal x5, L1
addi x5, x0, 111
L1:
addi x1, x1, -19
lw x3, 24(x0)
lw x2, 12(x0)
lw x2, 8(x0)
add x5, x6, x1
jal x3, L2
addi x5, x0, 111
L2:
beq x5, x1, L3
addi x6, x5, -4
L3:
slt x4, x2, x3
slt x4, x6, x1
beq x6, x3, L4
L4:
add x5, x2, x5
sw x4, 8(x0)
sw x5, 12(x0)
or x2, x1, x2
slti x3, x4, 24
lw x5, 8(x0)
andi x2, x6, -39
or x6, x1, x1
lw x1, 16(x0)
slt x1, x3, x1
and x2, x3, x5
addi x1, x4, -16
addi x2, x4, -50
jal x0, L5
addi x3, x0, 111
L5:
ori x1, x4, 25
slt x6, x1, x3
slt x2, x6, x5
slt x4, x2, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
