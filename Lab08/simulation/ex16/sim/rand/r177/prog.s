addi x1, x0, -23
addi x2, x0, 13
addi x3, x0, 3
addi x4, x0, 24
addi x5, x0, -26
addi x6, x0, 40
sw x4, 0(x0)
sw x1, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x6, 20(x0)
sw x3, 24(x0)
sw x6, 28(x0)
sw x1, 20(x0)
sw x4, 24(x0)
beq x1, x5, L0
L0:
sw x6, 24(x0)
sw x2, 20(x0)
and x4, x3, x6
beq x6, x1, L1
L1:
sub x4, x5, x5
addi x5, x6, 41
and x5, x6, x5
ori x5, x1, 12
lw x4, 16(x0)
and x3, x3, x5
lw x6, 4(x0)
lw x3, 28(x0)
lw x5, 12(x0)
and x6, x5, x5
sub x4, x4, x1
sw x2, 20(x0)
lw x5, 12(x0)
lw x1, 20(x0)
slt x1, x5, x4
add x3, x2, x3
sw x1, 8(x0)
or x2, x2, x6
lw x2, 20(x0)
or x1, x4, x1
sw x2, 4(x0)
or x4, x5, x4
beq x1, x4, L2
L2:
sw x4, 8(x0)
ori x4, x1, -3
sw x5, 20(x0)
lw x4, 12(x0)
add x2, x6, x2
andi x3, x4, 23
add x4, x2, x5
sub x3, x2, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
