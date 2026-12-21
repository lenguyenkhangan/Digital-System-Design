addi x1, x0, 46
addi x2, x0, 4
addi x3, x0, 16
addi x4, x0, -50
addi x5, x0, 6
addi x6, x0, -47
sw x6, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
addi x1, x3, 17
lw x1, 16(x0)
add x2, x6, x3
andi x1, x2, -53
ori x5, x4, 47
or x6, x1, x2
slt x2, x3, x2
lw x3, 0(x0)
sw x2, 4(x0)
slt x4, x4, x5
andi x3, x6, 56
slt x3, x6, x3
slt x4, x2, x1
beq x1, x3, L0
L0:
slt x1, x5, x2
jal x2, L1
addi x2, x0, 111
L1:
slti x1, x4, -17
slt x6, x3, x1
sw x6, 8(x0)
sw x5, 28(x0)
ori x1, x1, -44
slt x1, x4, x3
beq x4, x1, L2
addi x1, x6, 8
L2:
and x2, x3, x1
slti x3, x1, -15
beq x4, x4, L3
addi x6, x3, 7
L3:
sw x1, 8(x0)
or x6, x4, x4
sw x6, 0(x0)
sw x5, 4(x0)
or x3, x1, x6
lw x1, 0(x0)
beq x2, x1, L4
addi x2, x4, 8
L4:
beq x1, x1, L5
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
