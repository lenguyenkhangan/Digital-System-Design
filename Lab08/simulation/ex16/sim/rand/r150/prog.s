addi x1, x0, -9
addi x2, x0, 1
addi x3, x0, -26
addi x4, x0, -21
addi x5, x0, -12
addi x6, x0, 11
sw x2, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x3, 28(x0)
lw x4, 8(x0)
sw x3, 4(x0)
lw x4, 0(x0)
and x2, x5, x2
lw x6, 0(x0)
lw x6, 8(x0)
slt x3, x4, x2
beq x1, x3, L0
L0:
beq x3, x2, L1
L1:
sw x3, 8(x0)
and x4, x1, x1
beq x2, x4, L2
addi x2, x1, -6
addi x2, x3, 0
L2:
andi x4, x4, -12
or x1, x4, x1
or x3, x1, x6
slt x3, x4, x2
sw x3, 0(x0)
sub x4, x4, x5
sub x3, x5, x4
lw x3, 4(x0)
add x5, x6, x6
sw x1, 28(x0)
andi x4, x1, 35
slt x2, x5, x6
or x3, x2, x6
sw x1, 4(x0)
or x4, x3, x1
lw x1, 24(x0)
lw x5, 20(x0)
or x6, x4, x3
lw x4, 12(x0)
beq x5, x3, L3
L3:
sub x2, x5, x4
slt x4, x4, x5
sw x3, 16(x0)
sub x1, x3, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
