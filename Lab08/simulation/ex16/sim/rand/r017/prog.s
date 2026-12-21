addi x1, x0, 16
addi x2, x0, 3
addi x3, x0, -12
addi x4, x0, -4
addi x5, x0, -13
addi x6, x0, -28
sw x6, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x1, 24(x0)
sw x2, 28(x0)
slt x6, x4, x3
sw x6, 24(x0)
sub x5, x1, x2
sub x6, x5, x5
add x1, x6, x6
slt x1, x5, x4
add x4, x5, x3
ori x5, x1, -52
jal x0, L0
addi x4, x0, 111
L0:
slt x5, x2, x2
jal x0, L1
addi x3, x0, 111
L1:
slt x5, x5, x5
beq x6, x3, L2
addi x3, x2, 1
L2:
and x5, x5, x3
and x3, x1, x4
ori x1, x6, 2
slt x6, x4, x1
slti x6, x2, 36
add x3, x2, x6
beq x5, x3, L3
addi x3, x1, -4
L3:
beq x6, x3, L4
addi x6, x4, 6
L4:
sub x1, x5, x6
and x3, x5, x2
or x4, x5, x4
or x4, x5, x6
or x4, x2, x2
add x2, x3, x5
jal x4, L5
addi x1, x0, 111
L5:
beq x5, x2, L6
addi x2, x5, 1
addi x3, x2, -3
L6:
add x3, x4, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
