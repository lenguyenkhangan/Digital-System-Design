addi x1, x0, -16
addi x2, x0, -44
addi x3, x0, 42
addi x4, x0, 15
addi x5, x0, 11
addi x6, x0, -3
sw x4, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x2, 20(x0)
sw x3, 24(x0)
sw x4, 28(x0)
lw x1, 28(x0)
or x1, x2, x2
or x3, x4, x4
add x1, x5, x4
andi x6, x3, -28
sub x6, x5, x6
or x3, x2, x6
sw x4, 0(x0)
slt x2, x6, x6
addi x2, x2, -18
and x6, x5, x2
slt x5, x4, x1
slt x6, x2, x2
jal x5, L0
addi x2, x0, 111
L0:
sw x6, 24(x0)
andi x6, x2, -54
lw x1, 4(x0)
addi x2, x5, 32
ori x6, x1, 53
jal x0, L1
addi x2, x0, 111
L1:
and x6, x6, x2
lw x3, 8(x0)
sub x3, x1, x1
and x3, x3, x3
and x2, x6, x4
and x2, x6, x1
lw x6, 20(x0)
sw x5, 28(x0)
lw x5, 28(x0)
add x6, x1, x5
beq x4, x4, L2
L2:
jal x3, L3
addi x5, x0, 111
L3:
beq x3, x5, L4
L4:
sw x2, 12(x0)
sub x3, x4, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
