addi x1, x0, 0
addi x2, x0, -26
addi x3, x0, -8
addi x4, x0, -27
addi x5, x0, 30
addi x6, x0, -49
sw x5, 0(x0)
sw x6, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
jal x5, L0
addi x2, x0, 111
L0:
andi x3, x6, 14
sub x4, x3, x1
beq x4, x2, L1
L1:
slt x1, x2, x6
jal x6, L2
addi x4, x0, 111
L2:
slti x4, x5, -27
and x2, x2, x4
lw x6, 4(x0)
ori x1, x4, -9
jal x0, L3
addi x4, x0, 111
L3:
lw x5, 24(x0)
slt x3, x6, x4
sw x4, 0(x0)
lw x4, 20(x0)
or x3, x2, x5
lw x6, 0(x0)
lw x2, 12(x0)
beq x2, x6, L4
L4:
slti x4, x2, -53
jal x6, L5
addi x2, x0, 111
L5:
lw x4, 16(x0)
slt x6, x3, x5
beq x3, x6, L6
L6:
or x3, x2, x2
beq x4, x5, L7
addi x4, x5, 3
addi x2, x6, -8
L7:
and x3, x3, x4
or x4, x6, x6
beq x3, x5, L8
addi x2, x3, -3
L8:
or x2, x6, x3
slt x5, x6, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
