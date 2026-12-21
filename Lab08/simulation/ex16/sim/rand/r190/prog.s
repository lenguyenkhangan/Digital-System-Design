addi x1, x0, -41
addi x2, x0, -29
addi x3, x0, 46
addi x4, x0, -8
addi x5, x0, -3
addi x6, x0, -24
sw x2, 0(x0)
sw x4, 4(x0)
sw x4, 8(x0)
sw x1, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
and x5, x1, x5
lw x4, 20(x0)
or x6, x1, x4
addi x3, x5, -30
slt x6, x1, x4
slt x5, x4, x4
lw x3, 16(x0)
add x2, x2, x3
lw x4, 12(x0)
slt x5, x3, x3
lw x4, 24(x0)
beq x6, x3, L0
addi x5, x2, 5
addi x4, x3, -1
L0:
and x1, x4, x5
slti x5, x3, -33
lw x2, 28(x0)
or x2, x4, x4
beq x3, x4, L1
addi x6, x1, 0
addi x3, x2, 7
L1:
andi x4, x1, -38
sw x5, 16(x0)
slt x5, x1, x6
lw x3, 16(x0)
lw x4, 16(x0)
lw x3, 28(x0)
lw x2, 0(x0)
sw x5, 8(x0)
ori x1, x6, 31
slt x1, x2, x5
jal x1, L2
addi x4, x0, 111
L2:
slti x5, x5, 3
slt x5, x5, x3
sw x2, 12(x0)
jal x0, L3
addi x4, x0, 111
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
