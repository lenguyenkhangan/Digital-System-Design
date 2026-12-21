addi x1, x0, -15
addi x2, x0, -35
addi x3, x0, 14
addi x4, x0, 11
addi x5, x0, 22
addi x6, x0, -27
sw x4, 0(x0)
sw x3, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x5, 28(x0)
or x1, x1, x3
sw x3, 24(x0)
ori x4, x2, -13
sw x4, 20(x0)
beq x2, x1, L0
L0:
beq x3, x6, L1
L1:
beq x5, x2, L2
addi x4, x1, -7
addi x6, x1, -3
L2:
or x2, x4, x4
sw x3, 16(x0)
or x4, x1, x4
sw x1, 20(x0)
andi x3, x4, -3
beq x3, x4, L3
addi x3, x6, 4
L3:
add x1, x6, x1
beq x5, x4, L4
addi x1, x6, -3
addi x3, x1, -2
L4:
sub x6, x3, x2
slti x6, x6, -25
sub x2, x2, x5
jal x0, L5
addi x4, x0, 111
L5:
sw x5, 24(x0)
and x4, x3, x2
sw x4, 24(x0)
ori x2, x4, -47
slt x6, x1, x1
ori x5, x6, -43
lw x3, 28(x0)
addi x1, x1, -52
and x3, x4, x5
or x5, x4, x3
lw x1, 4(x0)
slt x6, x6, x4
sw x2, 8(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
