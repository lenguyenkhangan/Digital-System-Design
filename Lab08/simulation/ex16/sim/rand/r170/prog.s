addi x1, x0, 50
addi x2, x0, -6
addi x3, x0, 25
addi x4, x0, -10
addi x5, x0, -10
addi x6, x0, -39
sw x2, 0(x0)
sw x3, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x1, 16(x0)
sw x2, 20(x0)
sw x1, 24(x0)
sw x4, 28(x0)
beq x5, x4, L0
L0:
andi x5, x2, 53
sub x4, x5, x2
or x4, x5, x1
lw x5, 0(x0)
and x1, x3, x4
add x3, x5, x1
and x1, x2, x5
ori x5, x2, 37
add x2, x2, x3
addi x5, x1, 53
beq x6, x1, L1
addi x6, x5, -6
addi x5, x1, 7
L1:
sub x5, x2, x2
lw x1, 4(x0)
lw x1, 20(x0)
lw x3, 24(x0)
sw x3, 12(x0)
slt x6, x2, x5
and x1, x2, x1
lw x3, 16(x0)
sw x4, 12(x0)
add x5, x3, x4
lw x4, 8(x0)
sub x5, x2, x2
add x2, x3, x3
slt x2, x2, x4
slt x1, x1, x3
lw x1, 0(x0)
and x2, x2, x4
lw x4, 0(x0)
jal x6, L2
addi x6, x0, 111
L2:
and x1, x6, x1
and x3, x1, x6
beq x5, x1, L3
addi x4, x4, -5
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
