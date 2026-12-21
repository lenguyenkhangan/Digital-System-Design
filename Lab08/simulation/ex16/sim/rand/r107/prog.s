addi x1, x0, -19
addi x2, x0, 29
addi x3, x0, 24
addi x4, x0, 48
addi x5, x0, 43
addi x6, x0, 34
sw x4, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
and x1, x6, x6
sw x5, 12(x0)
beq x5, x2, L0
L0:
or x1, x2, x1
sub x4, x3, x1
slt x4, x2, x1
or x3, x3, x1
lw x6, 12(x0)
sub x1, x5, x4
sw x6, 16(x0)
sw x5, 28(x0)
add x4, x5, x5
ori x4, x6, 0
slt x4, x6, x6
beq x3, x4, L1
addi x6, x6, 2
L1:
beq x5, x2, L2
addi x4, x4, -5
L2:
slti x4, x4, -44
sub x2, x1, x6
jal x3, L3
addi x2, x0, 111
L3:
ori x1, x6, -3
sub x3, x3, x1
jal x4, L4
addi x6, x0, 111
L4:
and x6, x1, x1
lw x2, 24(x0)
lw x1, 12(x0)
beq x3, x3, L5
addi x3, x1, -9
addi x4, x2, -4
L5:
sw x2, 24(x0)
lw x6, 0(x0)
jal x6, L6
addi x4, x0, 111
L6:
andi x3, x3, -15
or x4, x2, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
