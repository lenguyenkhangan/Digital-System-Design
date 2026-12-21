addi x1, x0, -19
addi x2, x0, -22
addi x3, x0, 26
addi x4, x0, -12
addi x5, x0, 22
addi x6, x0, 44
sw x2, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x6, 24(x0)
sw x1, 28(x0)
slt x6, x2, x4
lw x4, 16(x0)
sub x4, x2, x4
beq x3, x6, L0
addi x6, x5, 4
addi x1, x5, -4
L0:
beq x1, x4, L1
addi x1, x4, 5
addi x6, x5, -8
L1:
ori x5, x1, 44
sw x5, 12(x0)
lw x6, 12(x0)
slti x6, x5, 12
slti x1, x1, 2
and x5, x2, x4
lw x2, 4(x0)
ori x5, x3, 34
sub x2, x5, x2
lw x1, 12(x0)
slt x6, x3, x3
or x5, x4, x4
or x5, x2, x4
addi x3, x3, 58
ori x2, x5, -6
or x4, x2, x4
slt x5, x4, x4
addi x5, x4, -37
andi x5, x1, 19
addi x1, x5, -39
beq x2, x4, L2
addi x6, x5, -7
addi x4, x2, -8
L2:
sw x3, 28(x0)
jal x4, L3
addi x5, x0, 111
L3:
slti x2, x1, -58
addi x1, x2, -50
addi x2, x6, -52
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
