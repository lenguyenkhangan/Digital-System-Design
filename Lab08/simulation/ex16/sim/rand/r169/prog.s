addi x1, x0, -18
addi x2, x0, 16
addi x3, x0, 29
addi x4, x0, -28
addi x5, x0, 21
addi x6, x0, 15
sw x1, 0(x0)
sw x5, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x2, 28(x0)
sw x2, 28(x0)
lw x2, 0(x0)
sw x3, 0(x0)
slti x2, x5, -50
ori x5, x4, 43
beq x5, x2, L0
addi x6, x2, -6
L0:
sw x1, 16(x0)
lw x6, 24(x0)
or x5, x4, x1
andi x6, x6, -9
beq x4, x2, L1
addi x5, x1, 5
addi x5, x3, 7
L1:
slt x6, x1, x5
jal x0, L2
addi x5, x0, 111
L2:
lw x3, 12(x0)
add x1, x3, x4
beq x3, x6, L3
addi x1, x5, 8
addi x6, x3, 6
L3:
slt x2, x3, x2
and x2, x1, x1
slt x1, x2, x6
slti x3, x6, 47
or x1, x1, x4
jal x4, L4
addi x1, x0, 111
L4:
lw x3, 24(x0)
and x2, x6, x6
slti x5, x3, 28
add x4, x5, x6
beq x5, x3, L5
addi x4, x1, 9
addi x2, x6, 4
L5:
sw x3, 28(x0)
jal x6, L6
addi x6, x0, 111
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
