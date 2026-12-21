addi x1, x0, 6
addi x2, x0, 6
addi x3, x0, -13
addi x4, x0, -18
addi x5, x0, 11
addi x6, x0, 34
sw x1, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x3, 28(x0)
slt x6, x3, x6
sub x6, x2, x3
slt x6, x1, x1
lw x2, 24(x0)
andi x3, x4, -37
beq x3, x5, L0
addi x1, x1, 9
L0:
beq x5, x1, L1
addi x4, x1, 2
L1:
add x1, x3, x4
slt x6, x5, x6
or x5, x2, x5
sw x6, 0(x0)
sw x3, 8(x0)
and x1, x4, x2
sub x3, x1, x4
or x4, x6, x2
beq x5, x5, L2
addi x1, x5, 6
L2:
add x3, x5, x6
sw x4, 4(x0)
or x6, x5, x5
or x2, x2, x6
slt x3, x3, x5
sub x6, x4, x3
ori x1, x5, 40
or x4, x3, x3
add x6, x4, x4
and x1, x4, x5
add x3, x4, x5
sw x2, 24(x0)
slt x3, x4, x3
slt x6, x1, x5
and x5, x2, x3
sw x1, 0(x0)
sub x3, x4, x6
beq x4, x5, L3
addi x5, x2, 3
addi x3, x5, 5
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
