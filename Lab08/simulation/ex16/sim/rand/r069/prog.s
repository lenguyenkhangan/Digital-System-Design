addi x1, x0, 37
addi x2, x0, -46
addi x3, x0, -38
addi x4, x0, -29
addi x5, x0, -42
addi x6, x0, 27
sw x3, 0(x0)
sw x3, 4(x0)
sw x5, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x4, 28(x0)
sw x5, 28(x0)
and x4, x1, x4
slt x2, x3, x2
sw x4, 4(x0)
add x6, x5, x3
sub x2, x1, x2
beq x2, x4, L0
addi x1, x6, 1
addi x6, x3, 8
L0:
addi x1, x3, 14
or x6, x3, x2
lw x6, 16(x0)
ori x6, x4, 41
addi x4, x3, 26
lw x5, 0(x0)
sub x4, x6, x4
add x3, x4, x2
beq x4, x6, L1
L1:
lw x4, 16(x0)
or x5, x1, x4
ori x2, x5, -43
add x2, x5, x1
beq x6, x4, L2
L2:
jal x5, L3
addi x6, x0, 111
L3:
and x4, x4, x5
lw x4, 8(x0)
add x3, x1, x6
lw x2, 4(x0)
slt x2, x3, x5
slt x1, x5, x3
and x1, x5, x4
ori x3, x4, 58
slt x1, x5, x4
slt x6, x2, x3
lw x2, 24(x0)
sub x1, x4, x1
lw x2, 8(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
