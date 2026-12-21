addi x1, x0, -24
addi x2, x0, -2
addi x3, x0, 12
addi x4, x0, -24
addi x5, x0, 6
addi x6, x0, 15
sw x1, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
lw x6, 0(x0)
sw x4, 28(x0)
ori x5, x1, -22
sw x6, 16(x0)
add x5, x4, x2
beq x2, x2, L0
L0:
slti x5, x1, -38
lw x4, 0(x0)
lw x6, 12(x0)
slt x4, x6, x4
sub x2, x6, x3
jal x4, L1
addi x4, x0, 111
L1:
and x2, x1, x4
slt x2, x3, x2
sw x3, 12(x0)
sw x5, 4(x0)
and x1, x5, x3
jal x4, L2
addi x4, x0, 111
L2:
sub x1, x2, x4
beq x6, x1, L3
addi x4, x1, 5
L3:
lw x4, 8(x0)
add x6, x6, x2
add x2, x1, x6
lw x1, 12(x0)
sub x2, x3, x1
sw x5, 28(x0)
beq x5, x5, L4
addi x3, x3, 7
L4:
or x6, x6, x2
sw x1, 4(x0)
sw x1, 24(x0)
or x6, x5, x5
and x2, x2, x3
jal x6, L5
addi x3, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
