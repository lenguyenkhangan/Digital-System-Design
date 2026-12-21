addi x1, x0, -2
addi x2, x0, -8
addi x3, x0, -21
addi x4, x0, -29
addi x5, x0, -1
addi x6, x0, 23
sw x6, 0(x0)
sw x3, 4(x0)
sw x5, 8(x0)
sw x3, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
sw x4, 8(x0)
jal x3, L0
addi x6, x0, 111
L0:
lw x5, 0(x0)
addi x3, x6, 28
lw x2, 0(x0)
add x2, x6, x2
slt x2, x5, x1
slti x4, x1, -27
or x1, x4, x1
beq x1, x1, L1
L1:
slt x6, x4, x4
lw x5, 28(x0)
add x2, x1, x6
lw x6, 8(x0)
beq x6, x6, L2
addi x1, x5, 7
addi x4, x5, -6
L2:
jal x3, L3
addi x6, x0, 111
L3:
addi x6, x4, 6
slti x6, x2, 19
sw x3, 28(x0)
lw x2, 12(x0)
sub x2, x4, x6
slt x2, x5, x5
or x3, x1, x2
lw x1, 12(x0)
ori x4, x4, 26
sub x5, x6, x2
addi x6, x2, -54
andi x5, x6, 38
beq x3, x2, L4
addi x4, x5, -2
L4:
sw x5, 24(x0)
add x4, x6, x2
slti x5, x4, -18
beq x1, x2, L5
addi x4, x5, 3
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
