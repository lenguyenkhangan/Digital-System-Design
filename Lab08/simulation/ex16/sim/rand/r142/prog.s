addi x1, x0, 24
addi x2, x0, 38
addi x3, x0, 37
addi x4, x0, 31
addi x5, x0, 12
addi x6, x0, -29
sw x4, 0(x0)
sw x3, 4(x0)
sw x3, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
slt x5, x2, x5
beq x2, x1, L0
addi x3, x5, 1
addi x1, x1, 6
L0:
sw x3, 8(x0)
lw x1, 12(x0)
lw x3, 16(x0)
lw x6, 0(x0)
lw x5, 4(x0)
and x1, x2, x3
sub x1, x5, x2
sw x5, 0(x0)
sw x2, 16(x0)
sub x1, x4, x3
add x5, x2, x2
lw x5, 24(x0)
sw x4, 16(x0)
sw x4, 4(x0)
jal x5, L1
addi x1, x0, 111
L1:
slt x1, x4, x5
sw x2, 28(x0)
ori x6, x4, -7
ori x2, x5, 0
ori x2, x6, 35
add x3, x4, x6
or x2, x6, x4
sw x3, 8(x0)
or x3, x1, x4
and x4, x5, x4
lw x2, 12(x0)
beq x5, x1, L2
L2:
lw x6, 8(x0)
or x6, x3, x4
and x5, x5, x4
lw x3, 0(x0)
sw x4, 16(x0)
or x5, x4, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
