addi x1, x0, 35
addi x2, x0, -3
addi x3, x0, 30
addi x4, x0, 32
addi x5, x0, 24
addi x6, x0, -15
sw x4, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x3, 20(x0)
sw x1, 24(x0)
sw x5, 28(x0)
sw x3, 20(x0)
and x3, x3, x5
sw x2, 16(x0)
and x5, x1, x3
lw x3, 4(x0)
sub x1, x2, x6
lw x6, 4(x0)
and x4, x6, x4
sub x2, x6, x3
jal x0, L0
addi x3, x0, 111
L0:
sub x2, x3, x1
lw x2, 28(x0)
and x1, x6, x2
ori x1, x4, -25
ori x4, x6, -10
sw x5, 8(x0)
sw x2, 0(x0)
lw x4, 28(x0)
slt x4, x1, x3
andi x5, x1, -43
sub x4, x3, x3
lw x4, 16(x0)
lw x4, 16(x0)
addi x6, x4, -4
beq x6, x5, L1
addi x3, x3, -3
addi x1, x4, 1
L1:
ori x4, x4, 17
lw x4, 20(x0)
slt x2, x2, x3
sw x2, 28(x0)
and x4, x2, x3
sub x4, x3, x5
andi x2, x2, -51
slti x6, x3, -16
slti x5, x2, 3
sw x4, 8(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
