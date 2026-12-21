addi x1, x0, 28
addi x2, x0, 15
addi x3, x0, -36
addi x4, x0, -10
addi x5, x0, -35
addi x6, x0, -11
sw x2, 0(x0)
sw x2, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x3, 28(x0)
addi x3, x3, -53
slt x2, x4, x2
slti x3, x3, -64
addi x2, x6, -9
lw x3, 0(x0)
lw x1, 28(x0)
lw x2, 8(x0)
sw x4, 24(x0)
lw x2, 28(x0)
sw x2, 12(x0)
jal x6, L0
addi x6, x0, 111
L0:
ori x5, x6, -19
sub x1, x2, x5
lw x3, 12(x0)
lw x3, 4(x0)
ori x2, x2, 9
slti x1, x6, -42
beq x4, x1, L1
addi x6, x1, -3
L1:
sub x4, x4, x5
ori x6, x2, 0
andi x6, x4, -2
sw x2, 24(x0)
lw x3, 8(x0)
lw x4, 4(x0)
lw x1, 8(x0)
slt x2, x2, x4
sub x4, x2, x4
or x2, x1, x6
and x5, x4, x5
beq x6, x5, L2
addi x5, x3, -3
L2:
slt x3, x5, x4
sub x2, x4, x1
slti x1, x6, 52
slti x4, x6, 39
slti x5, x2, -40
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
