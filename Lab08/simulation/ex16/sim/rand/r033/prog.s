addi x1, x0, 23
addi x2, x0, -29
addi x3, x0, 30
addi x4, x0, -21
addi x5, x0, -15
addi x6, x0, 11
sw x6, 0(x0)
sw x5, 4(x0)
sw x5, 8(x0)
sw x2, 12(x0)
sw x6, 16(x0)
sw x5, 20(x0)
sw x5, 24(x0)
sw x3, 28(x0)
jal x3, L0
addi x6, x0, 111
L0:
lw x3, 28(x0)
beq x5, x6, L1
addi x4, x3, 1
addi x5, x6, -2
L1:
sub x1, x3, x3
jal x1, L2
addi x6, x0, 111
L2:
and x2, x5, x3
slt x5, x6, x3
add x2, x6, x1
slt x6, x6, x6
beq x2, x1, L3
L3:
sw x4, 16(x0)
or x2, x6, x6
slti x4, x3, 14
slti x1, x4, 28
or x2, x1, x5
lw x6, 28(x0)
and x1, x5, x6
ori x4, x5, 56
beq x4, x1, L4
addi x3, x3, -4
L4:
slt x2, x6, x3
jal x3, L5
addi x4, x0, 111
L5:
addi x3, x6, -61
add x1, x3, x5
addi x2, x2, -48
beq x5, x4, L6
addi x6, x3, -9
addi x2, x4, -9
L6:
beq x4, x1, L7
L7:
addi x2, x5, 21
add x6, x4, x3
sw x4, 16(x0)
lw x3, 20(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
