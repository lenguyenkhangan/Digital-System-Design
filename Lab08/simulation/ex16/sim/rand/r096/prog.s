addi x1, x0, -3
addi x2, x0, -10
addi x3, x0, 36
addi x4, x0, 0
addi x5, x0, -24
addi x6, x0, -38
sw x3, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x2, 16(x0)
sw x4, 20(x0)
sw x6, 24(x0)
sw x3, 28(x0)
sub x3, x3, x3
slti x1, x5, 49
slt x6, x3, x5
or x2, x1, x1
andi x2, x3, -35
beq x5, x6, L0
addi x3, x6, -3
L0:
sw x1, 16(x0)
beq x6, x5, L1
addi x4, x4, -7
addi x6, x5, 9
L1:
jal x2, L2
addi x1, x0, 111
L2:
andi x3, x2, 11
addi x4, x2, -64
sw x1, 8(x0)
sw x3, 8(x0)
lw x1, 12(x0)
and x1, x1, x2
and x6, x1, x5
slt x1, x2, x5
sub x3, x2, x3
sw x5, 28(x0)
add x2, x1, x2
slti x6, x1, -63
lw x6, 8(x0)
lw x4, 8(x0)
slt x3, x2, x2
sw x4, 28(x0)
slt x5, x3, x3
addi x2, x4, -20
ori x2, x2, 62
beq x6, x4, L3
L3:
slt x5, x5, x4
lw x5, 8(x0)
lw x3, 12(x0)
sw x2, 16(x0)
jal x6, L4
addi x4, x0, 111
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
