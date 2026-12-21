addi x1, x0, -47
addi x2, x0, -43
addi x3, x0, 48
addi x4, x0, -22
addi x5, x0, 49
addi x6, x0, -36
sw x4, 0(x0)
sw x6, 4(x0)
sw x3, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
and x1, x3, x5
slt x3, x3, x3
lw x4, 0(x0)
or x2, x6, x6
or x1, x3, x4
lw x3, 24(x0)
or x4, x3, x1
add x4, x1, x4
and x3, x3, x5
or x2, x5, x1
add x2, x2, x3
slti x4, x2, 42
slt x5, x4, x3
ori x6, x2, -15
sub x2, x1, x3
beq x2, x1, L0
addi x3, x6, 4
addi x1, x3, -9
L0:
slt x3, x5, x6
add x5, x4, x3
slt x3, x6, x5
and x6, x3, x2
beq x3, x5, L1
addi x1, x5, 1
addi x3, x2, 6
L1:
beq x1, x2, L2
addi x4, x3, -7
L2:
and x2, x4, x3
add x6, x5, x5
sw x1, 4(x0)
jal x0, L3
addi x2, x0, 111
L3:
beq x1, x6, L4
addi x2, x6, -2
L4:
or x3, x5, x2
lw x1, 28(x0)
lw x6, 8(x0)
beq x5, x2, L5
addi x2, x1, -8
addi x3, x6, -2
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
