addi x1, x0, 24
addi x2, x0, 39
addi x3, x0, -37
addi x4, x0, -43
addi x5, x0, -8
addi x6, x0, -7
sw x2, 0(x0)
sw x3, 4(x0)
sw x3, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x6, 24(x0)
sw x2, 28(x0)
and x1, x1, x3
and x3, x5, x4
add x6, x3, x2
slti x5, x6, -37
lw x2, 8(x0)
beq x6, x2, L0
addi x6, x6, -8
addi x6, x2, -6
L0:
addi x5, x5, 0
slt x4, x4, x3
add x5, x2, x2
andi x4, x3, 60
lw x6, 20(x0)
add x3, x1, x2
add x5, x6, x3
lw x6, 0(x0)
lw x5, 8(x0)
lw x3, 0(x0)
beq x3, x4, L1
L1:
sw x6, 28(x0)
lw x2, 0(x0)
and x5, x3, x3
andi x4, x2, -29
slt x6, x4, x4
or x1, x5, x5
sub x2, x1, x3
and x4, x3, x2
and x5, x1, x1
slt x4, x2, x6
or x5, x5, x4
or x5, x3, x5
and x6, x1, x2
and x4, x4, x4
or x4, x6, x5
beq x4, x1, L2
addi x4, x4, 8
L2:
add x1, x6, x4
sw x4, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
