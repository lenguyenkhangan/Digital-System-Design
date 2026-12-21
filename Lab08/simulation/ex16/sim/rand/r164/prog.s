addi x1, x0, -38
addi x2, x0, 44
addi x3, x0, -12
addi x4, x0, -18
addi x5, x0, 9
addi x6, x0, 12
sw x5, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x1, 24(x0)
sw x5, 28(x0)
add x3, x3, x6
sw x6, 4(x0)
lw x6, 16(x0)
lw x6, 12(x0)
jal x1, L0
addi x2, x0, 111
L0:
or x2, x6, x1
or x1, x2, x6
and x4, x2, x5
or x2, x5, x1
or x3, x1, x4
slti x3, x6, 19
jal x2, L1
addi x3, x0, 111
L1:
slt x1, x5, x5
lw x2, 12(x0)
lw x1, 28(x0)
lw x5, 24(x0)
and x6, x5, x2
addi x1, x4, 55
ori x4, x5, 39
add x1, x5, x6
slt x4, x2, x4
andi x4, x5, -49
or x3, x4, x2
beq x1, x5, L2
L2:
sw x4, 28(x0)
and x5, x5, x5
beq x2, x4, L3
addi x3, x6, -9
L3:
or x5, x2, x1
and x2, x1, x1
jal x2, L4
addi x1, x0, 111
L4:
lw x3, 16(x0)
slt x5, x6, x6
add x5, x1, x6
slt x3, x6, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
