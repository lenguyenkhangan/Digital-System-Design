addi x1, x0, 13
addi x2, x0, -16
addi x3, x0, -4
addi x4, x0, 31
addi x5, x0, -19
addi x6, x0, 38
sw x4, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
and x2, x3, x1
slt x2, x1, x3
beq x6, x1, L0
L0:
lw x3, 24(x0)
add x3, x3, x4
slt x4, x3, x6
addi x3, x5, 41
lw x6, 28(x0)
andi x5, x5, 63
ori x5, x3, -26
or x1, x5, x6
andi x6, x5, -39
sw x2, 20(x0)
sub x5, x1, x1
lw x3, 28(x0)
slti x4, x4, -33
slt x1, x1, x4
slt x3, x3, x5
beq x3, x2, L1
addi x2, x1, -7
L1:
add x2, x1, x2
sub x6, x3, x1
ori x2, x5, -58
slt x4, x4, x3
and x1, x5, x5
sw x3, 0(x0)
add x4, x3, x2
slt x4, x6, x3
addi x1, x5, -37
and x4, x4, x3
sw x3, 12(x0)
andi x2, x2, -52
beq x2, x2, L2
L2:
lw x6, 16(x0)
slti x1, x2, -6
ori x5, x1, 62
sub x2, x3, x5
or x2, x4, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
