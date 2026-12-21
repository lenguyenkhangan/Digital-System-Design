addi x1, x0, -9
addi x2, x0, 15
addi x3, x0, 29
addi x4, x0, -49
addi x5, x0, -17
addi x6, x0, -31
sw x2, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x2, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x2, 28(x0)
slti x6, x5, -31
slt x2, x1, x3
sub x6, x5, x2
add x4, x4, x1
slt x2, x2, x2
and x5, x1, x3
sub x1, x1, x1
or x2, x4, x4
sw x3, 4(x0)
slt x5, x2, x2
addi x5, x3, 2
lw x1, 12(x0)
ori x6, x5, -2
slt x2, x1, x4
andi x2, x5, 48
and x4, x4, x3
or x6, x3, x5
andi x4, x1, 52
and x5, x5, x6
lw x1, 4(x0)
sub x3, x5, x6
beq x5, x5, L0
addi x5, x4, -8
L0:
and x1, x5, x5
and x6, x5, x5
lw x6, 24(x0)
slt x6, x3, x3
add x4, x5, x4
lw x3, 28(x0)
lw x6, 24(x0)
sub x6, x4, x4
lw x2, 4(x0)
andi x6, x4, -21
sub x4, x1, x3
sub x6, x2, x2
lw x6, 0(x0)
and x3, x4, x1
beq x3, x5, L1
addi x1, x6, -1
L1:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
