addi x1, x0, 41
addi x2, x0, -1
addi x3, x0, 24
addi x4, x0, -27
addi x5, x0, -23
addi x6, x0, -29
sw x2, 0(x0)
sw x2, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
add x1, x4, x4
or x2, x4, x6
lw x4, 16(x0)
sw x3, 16(x0)
add x6, x3, x6
beq x3, x6, L0
L0:
sub x2, x6, x5
sw x3, 16(x0)
beq x5, x4, L1
L1:
lw x3, 8(x0)
andi x3, x5, -43
lw x3, 12(x0)
or x3, x4, x1
slt x3, x3, x2
sw x3, 0(x0)
or x4, x6, x3
ori x1, x1, 40
sw x5, 24(x0)
beq x3, x3, L2
addi x3, x2, 1
L2:
lw x1, 0(x0)
beq x1, x6, L3
addi x4, x4, 3
addi x3, x3, 5
L3:
add x3, x3, x6
add x1, x4, x4
slt x2, x2, x5
add x4, x2, x2
add x1, x1, x2
andi x6, x4, 21
sw x1, 8(x0)
sw x5, 28(x0)
slti x3, x3, 53
lw x4, 8(x0)
sub x2, x5, x2
slt x3, x3, x2
slt x1, x3, x6
lw x2, 4(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
