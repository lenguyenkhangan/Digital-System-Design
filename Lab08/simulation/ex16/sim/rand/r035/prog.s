addi x1, x0, 20
addi x2, x0, -8
addi x3, x0, 46
addi x4, x0, -34
addi x5, x0, 45
addi x6, x0, -7
sw x2, 0(x0)
sw x3, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
sw x3, 4(x0)
or x5, x1, x1
or x1, x3, x6
sub x2, x3, x1
and x5, x1, x4
sub x2, x5, x1
slti x4, x4, 35
slt x5, x4, x5
sw x3, 28(x0)
or x4, x4, x2
sub x1, x3, x5
add x5, x2, x1
sub x6, x2, x1
lw x4, 0(x0)
lw x5, 16(x0)
slti x6, x4, 6
slti x2, x3, 10
addi x6, x1, 25
lw x6, 28(x0)
beq x4, x1, L0
L0:
lw x3, 8(x0)
jal x3, L1
addi x1, x0, 111
L1:
or x1, x4, x3
addi x1, x2, 62
slt x5, x1, x6
or x6, x6, x5
sw x2, 24(x0)
slt x6, x2, x6
sw x2, 8(x0)
jal x5, L2
addi x2, x0, 111
L2:
slti x1, x5, 3
add x2, x3, x3
ori x1, x4, -34
slt x5, x6, x4
add x1, x4, x4
sub x1, x2, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
