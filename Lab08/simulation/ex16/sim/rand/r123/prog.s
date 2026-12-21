addi x1, x0, -44
addi x2, x0, -16
addi x3, x0, -39
addi x4, x0, 48
addi x5, x0, 2
addi x6, x0, -16
sw x1, 0(x0)
sw x1, 4(x0)
sw x4, 8(x0)
sw x5, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x1, 28(x0)
sub x3, x5, x3
or x4, x1, x5
add x3, x6, x4
beq x6, x2, L0
L0:
sw x4, 28(x0)
slt x1, x3, x3
sw x6, 20(x0)
slt x6, x5, x4
lw x6, 24(x0)
add x1, x6, x2
beq x3, x2, L1
addi x3, x5, 3
L1:
beq x4, x4, L2
addi x3, x1, -3
addi x5, x1, 2
L2:
slt x3, x2, x4
slti x1, x6, -5
slti x2, x2, 32
sw x2, 28(x0)
and x3, x3, x6
jal x1, L3
addi x5, x0, 111
L3:
add x3, x6, x1
addi x1, x5, 39
add x3, x3, x4
sw x3, 0(x0)
lw x2, 8(x0)
add x2, x6, x1
sw x3, 8(x0)
beq x4, x3, L4
L4:
andi x3, x5, 34
addi x6, x2, 25
slti x6, x6, 13
ori x1, x2, -29
and x1, x5, x6
and x5, x3, x1
beq x2, x3, L5
addi x4, x1, 7
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
