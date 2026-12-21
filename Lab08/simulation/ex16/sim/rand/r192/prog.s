addi x1, x0, -3
addi x2, x0, -12
addi x3, x0, -39
addi x4, x0, 9
addi x5, x0, -11
addi x6, x0, 4
sw x3, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x6, 12(x0)
sw x2, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
jal x3, L0
addi x4, x0, 111
L0:
and x6, x3, x3
andi x4, x6, 0
jal x3, L1
addi x2, x0, 111
L1:
lw x2, 4(x0)
lw x1, 8(x0)
beq x4, x3, L2
addi x5, x6, -8
addi x2, x4, -5
L2:
slti x6, x6, 3
lw x6, 4(x0)
beq x4, x3, L3
addi x1, x3, 7
addi x2, x2, 5
L3:
slt x5, x2, x5
sw x3, 12(x0)
addi x6, x1, 63
slt x4, x6, x4
sw x2, 8(x0)
ori x4, x6, 19
slti x6, x2, 50
ori x3, x4, 22
lw x2, 16(x0)
beq x4, x4, L4
addi x1, x2, -7
L4:
sw x4, 16(x0)
add x3, x4, x3
sub x5, x3, x3
lw x3, 16(x0)
lw x4, 24(x0)
or x3, x4, x1
beq x2, x2, L5
addi x6, x2, -6
L5:
beq x6, x6, L6
L6:
lw x5, 8(x0)
slti x5, x1, -35
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
