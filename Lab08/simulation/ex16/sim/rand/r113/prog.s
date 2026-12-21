addi x1, x0, -47
addi x2, x0, 33
addi x3, x0, 42
addi x4, x0, -15
addi x5, x0, -48
addi x6, x0, 11
sw x5, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x1, 16(x0)
sw x1, 20(x0)
sw x3, 24(x0)
sw x2, 28(x0)
slti x4, x3, 22
add x4, x4, x3
ori x2, x5, 62
lw x2, 16(x0)
lw x2, 0(x0)
ori x1, x6, -31
slt x2, x4, x1
sub x6, x5, x1
sub x5, x5, x3
slt x4, x1, x6
lw x5, 12(x0)
and x2, x3, x5
sub x1, x6, x2
sw x6, 12(x0)
add x3, x2, x6
or x2, x5, x4
addi x3, x2, 34
slti x5, x3, -22
slt x4, x2, x2
sub x4, x2, x4
slt x6, x4, x5
lw x3, 24(x0)
beq x5, x5, L0
addi x5, x4, -2
addi x3, x4, -1
L0:
lw x4, 16(x0)
jal x2, L1
addi x1, x0, 111
L1:
slti x2, x6, 10
lw x1, 20(x0)
and x6, x3, x5
sub x1, x5, x1
sw x3, 20(x0)
jal x2, L2
addi x4, x0, 111
L2:
addi x3, x3, -20
add x1, x1, x6
slt x4, x6, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
