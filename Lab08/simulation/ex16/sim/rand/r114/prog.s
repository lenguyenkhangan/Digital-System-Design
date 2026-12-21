addi x1, x0, -20
addi x2, x0, 22
addi x3, x0, -38
addi x4, x0, -7
addi x5, x0, 35
addi x6, x0, -19
sw x6, 0(x0)
sw x5, 4(x0)
sw x1, 8(x0)
sw x2, 12(x0)
sw x5, 16(x0)
sw x5, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
and x1, x5, x3
lw x1, 4(x0)
slti x5, x3, 53
slt x6, x2, x3
sub x6, x1, x1
andi x6, x3, -15
addi x1, x5, 12
sw x4, 4(x0)
sub x1, x2, x2
slti x2, x5, 26
add x3, x4, x5
sw x5, 0(x0)
lw x1, 20(x0)
sub x6, x1, x4
or x3, x5, x5
addi x3, x3, -25
slti x4, x1, -47
jal x4, L0
addi x5, x0, 111
L0:
andi x4, x5, -19
jal x6, L1
addi x1, x0, 111
L1:
sw x5, 28(x0)
lw x4, 20(x0)
add x3, x1, x1
and x6, x4, x5
add x2, x1, x3
beq x4, x6, L2
addi x4, x3, -1
L2:
slt x2, x6, x2
lw x4, 28(x0)
slti x3, x5, 12
sw x1, 20(x0)
sw x4, 12(x0)
and x1, x1, x2
and x3, x6, x5
lw x5, 12(x0)
slti x4, x4, -51
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
