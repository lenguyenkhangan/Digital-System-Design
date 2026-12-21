addi x1, x0, 23
addi x2, x0, -43
addi x3, x0, 23
addi x4, x0, 26
addi x5, x0, 8
addi x6, x0, -19
sw x6, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x2, 20(x0)
sw x6, 24(x0)
sw x2, 28(x0)
beq x1, x6, L0
addi x3, x5, -5
addi x3, x2, 6
L0:
or x4, x4, x3
ori x1, x6, -20
sub x2, x4, x4
beq x2, x4, L1
L1:
lw x1, 8(x0)
lw x2, 0(x0)
beq x3, x6, L2
L2:
or x5, x3, x4
addi x5, x3, 27
sw x6, 8(x0)
addi x2, x2, 14
or x1, x5, x1
beq x6, x3, L3
addi x6, x2, -5
L3:
sw x4, 12(x0)
beq x4, x1, L4
addi x5, x6, 1
L4:
lw x5, 16(x0)
andi x5, x1, -16
lw x4, 20(x0)
ori x4, x6, -59
addi x5, x1, -22
slt x1, x4, x2
beq x3, x1, L5
addi x1, x2, -3
addi x5, x2, -7
L5:
slt x6, x4, x4
beq x4, x4, L6
addi x1, x1, -9
addi x5, x3, -4
L6:
lw x1, 20(x0)
lw x1, 24(x0)
and x3, x4, x5
sub x2, x2, x4
lw x2, 16(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
