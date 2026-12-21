addi x1, x0, -24
addi x2, x0, 41
addi x3, x0, -39
addi x4, x0, 11
addi x5, x0, 34
addi x6, x0, 23
sw x5, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x3, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x3, 24(x0)
sw x3, 28(x0)
andi x3, x1, -54
jal x4, L0
addi x1, x0, 111
L0:
add x5, x2, x1
add x5, x3, x2
add x4, x1, x1
slt x6, x2, x1
ori x6, x1, 22
ori x2, x5, 48
beq x5, x5, L1
addi x4, x5, -8
L1:
slti x5, x6, -18
beq x3, x2, L2
addi x1, x5, 3
L2:
andi x1, x5, -7
jal x2, L3
addi x6, x0, 111
L3:
or x3, x3, x3
slt x1, x3, x4
or x1, x5, x4
or x1, x2, x6
beq x6, x5, L4
L4:
add x5, x4, x1
sub x4, x1, x6
and x5, x1, x1
jal x2, L5
addi x4, x0, 111
L5:
or x1, x4, x2
slti x1, x4, -6
lw x1, 28(x0)
or x2, x6, x3
addi x5, x5, 59
lw x4, 20(x0)
sub x3, x4, x3
lw x5, 0(x0)
sw x1, 16(x0)
slt x6, x1, x2
beq x2, x3, L6
addi x3, x4, -3
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
