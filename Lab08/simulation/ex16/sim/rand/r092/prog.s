addi x1, x0, 3
addi x2, x0, 16
addi x3, x0, 22
addi x4, x0, 20
addi x5, x0, 21
addi x6, x0, 25
sw x3, 0(x0)
sw x6, 4(x0)
sw x1, 8(x0)
sw x5, 12(x0)
sw x5, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x1, 28(x0)
addi x6, x3, -58
lw x6, 8(x0)
lw x2, 28(x0)
lw x2, 8(x0)
sw x3, 24(x0)
sub x2, x6, x2
slti x2, x5, -63
add x3, x3, x3
beq x5, x5, L0
L0:
and x2, x5, x5
or x1, x1, x6
ori x3, x3, -8
ori x4, x2, -62
slt x2, x6, x5
add x4, x6, x1
beq x3, x6, L1
addi x1, x1, 7
addi x1, x4, 3
L1:
sw x6, 12(x0)
sub x4, x5, x3
lw x6, 24(x0)
sw x4, 4(x0)
sw x2, 20(x0)
addi x5, x4, 14
slt x2, x6, x2
add x6, x4, x5
beq x4, x6, L2
addi x3, x6, -4
addi x4, x4, 0
L2:
sw x5, 20(x0)
add x5, x5, x5
andi x6, x3, 16
sub x3, x3, x5
slt x3, x2, x2
beq x4, x3, L3
addi x4, x4, -3
L3:
sw x3, 4(x0)
sub x3, x1, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
