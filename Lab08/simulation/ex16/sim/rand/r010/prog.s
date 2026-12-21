addi x1, x0, 23
addi x2, x0, -46
addi x3, x0, 4
addi x4, x0, 11
addi x5, x0, 23
addi x6, x0, -49
sw x2, 0(x0)
sw x4, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x6, 16(x0)
sw x2, 20(x0)
sw x1, 24(x0)
sw x5, 28(x0)
ori x1, x2, -53
slti x2, x5, 43
sub x6, x3, x4
lw x6, 28(x0)
sw x5, 24(x0)
sub x1, x2, x2
beq x5, x3, L0
L0:
or x5, x4, x4
sub x5, x3, x5
sw x1, 0(x0)
addi x5, x6, -26
add x3, x5, x2
jal x0, L1
addi x2, x0, 111
L1:
beq x4, x4, L2
L2:
lw x2, 8(x0)
beq x4, x3, L3
L3:
lw x2, 20(x0)
add x2, x1, x5
and x3, x2, x1
slti x5, x2, -3
lw x3, 28(x0)
or x4, x6, x4
slt x5, x5, x3
or x6, x2, x5
or x4, x1, x1
andi x1, x3, -37
lw x4, 24(x0)
sw x6, 16(x0)
beq x4, x4, L4
addi x6, x5, 7
L4:
add x2, x3, x5
lw x6, 28(x0)
sub x1, x3, x4
lw x1, 4(x0)
jal x4, L5
addi x2, x0, 111
L5:
sub x4, x2, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
