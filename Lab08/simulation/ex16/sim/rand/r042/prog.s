addi x1, x0, 31
addi x2, x0, -36
addi x3, x0, -47
addi x4, x0, 44
addi x5, x0, -15
addi x6, x0, -19
sw x2, 0(x0)
sw x2, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
andi x1, x1, -5
slti x1, x5, -8
slti x3, x1, 23
add x2, x3, x1
and x3, x3, x5
sw x5, 4(x0)
jal x3, L0
addi x6, x0, 111
L0:
lw x3, 4(x0)
sub x2, x3, x1
beq x3, x4, L1
addi x3, x2, 2
addi x3, x2, -1
L1:
lw x6, 8(x0)
slti x2, x2, 5
jal x2, L2
addi x6, x0, 111
L2:
and x1, x2, x1
ori x1, x2, -10
lw x4, 8(x0)
slt x2, x6, x5
or x5, x4, x5
add x2, x5, x4
sw x6, 8(x0)
sw x1, 24(x0)
slt x4, x5, x3
beq x6, x6, L3
L3:
lw x5, 20(x0)
add x4, x2, x4
jal x0, L4
addi x2, x0, 111
L4:
andi x1, x6, -25
add x2, x5, x5
ori x4, x1, 14
add x2, x5, x1
lw x1, 8(x0)
lw x5, 24(x0)
jal x2, L5
addi x6, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
