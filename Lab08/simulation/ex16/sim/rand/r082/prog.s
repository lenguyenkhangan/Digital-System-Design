addi x1, x0, -32
addi x2, x0, 48
addi x3, x0, 12
addi x4, x0, 14
addi x5, x0, -13
addi x6, x0, -28
sw x2, 0(x0)
sw x6, 4(x0)
sw x3, 8(x0)
sw x2, 12(x0)
sw x1, 16(x0)
sw x4, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
sw x5, 8(x0)
and x1, x6, x3
sw x2, 0(x0)
slt x6, x3, x1
or x6, x4, x4
add x4, x6, x3
and x1, x6, x2
add x1, x3, x1
lw x6, 24(x0)
beq x4, x1, L0
addi x3, x5, -3
L0:
lw x6, 28(x0)
slti x1, x1, 30
slti x1, x3, 50
slt x3, x5, x1
addi x2, x6, -53
sub x6, x3, x2
ori x4, x5, 7
lw x2, 12(x0)
sw x1, 12(x0)
lw x6, 28(x0)
sub x2, x5, x3
jal x4, L1
addi x3, x0, 111
L1:
beq x6, x1, L2
addi x2, x6, -1
addi x3, x5, 9
L2:
and x6, x2, x2
and x6, x3, x4
lw x4, 0(x0)
add x2, x4, x2
add x6, x1, x5
sw x3, 4(x0)
slt x3, x1, x4
lw x1, 0(x0)
slti x2, x1, 27
and x1, x2, x1
sw x2, 0(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
