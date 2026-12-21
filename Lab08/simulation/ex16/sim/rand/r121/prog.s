addi x1, x0, -39
addi x2, x0, -23
addi x3, x0, 24
addi x4, x0, 0
addi x5, x0, 30
addi x6, x0, -28
sw x5, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x6, 24(x0)
sw x4, 28(x0)
sub x6, x5, x4
slt x4, x3, x4
add x3, x2, x4
slt x2, x6, x4
slti x6, x3, -59
and x3, x4, x3
lw x5, 8(x0)
beq x6, x3, L0
addi x5, x1, 8
L0:
sub x6, x2, x1
lw x4, 4(x0)
sw x2, 12(x0)
lw x1, 24(x0)
sw x5, 28(x0)
sw x5, 16(x0)
lw x4, 0(x0)
sub x6, x4, x5
lw x2, 24(x0)
sw x1, 4(x0)
lw x5, 28(x0)
sub x2, x6, x3
sub x5, x6, x3
and x6, x1, x1
ori x6, x6, -62
add x2, x5, x3
sub x2, x6, x3
lw x6, 16(x0)
sw x1, 24(x0)
sw x2, 12(x0)
sub x4, x5, x2
sw x4, 12(x0)
and x1, x3, x2
beq x4, x5, L1
addi x5, x6, -4
addi x5, x4, 5
L1:
slt x1, x3, x3
and x4, x3, x5
slt x1, x1, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
