addi x1, x0, -26
addi x2, x0, -38
addi x3, x0, -12
addi x4, x0, 35
addi x5, x0, 43
addi x6, x0, -18
sw x6, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x2, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x6, 28(x0)
slt x6, x4, x4
and x2, x6, x2
andi x6, x4, -20
sw x1, 12(x0)
sw x4, 16(x0)
sub x6, x5, x3
lw x6, 24(x0)
beq x1, x6, L0
addi x1, x1, 5
addi x6, x3, -2
L0:
andi x1, x4, -31
slt x3, x3, x5
add x6, x5, x5
add x2, x1, x1
ori x4, x2, -16
slti x4, x5, -32
sub x2, x4, x4
beq x1, x2, L1
addi x1, x3, 1
addi x2, x2, 1
L1:
beq x2, x1, L2
addi x2, x1, 9
L2:
lw x6, 28(x0)
add x4, x2, x4
and x4, x2, x5
beq x4, x5, L3
addi x3, x3, 6
L3:
or x2, x4, x3
addi x1, x5, 61
slti x5, x3, 16
sub x2, x3, x6
lw x3, 0(x0)
slt x5, x4, x5
slt x6, x5, x4
lw x5, 12(x0)
sub x3, x4, x3
slti x3, x4, 9
lw x4, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
