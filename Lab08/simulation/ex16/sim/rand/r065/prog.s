addi x1, x0, 3
addi x2, x0, -14
addi x3, x0, -14
addi x4, x0, 15
addi x5, x0, -22
addi x6, x0, 6
sw x4, 0(x0)
sw x5, 4(x0)
sw x4, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x2, 28(x0)
sub x5, x4, x3
lw x5, 16(x0)
add x5, x6, x2
and x3, x3, x5
lw x6, 28(x0)
ori x6, x2, 0
jal x6, L0
addi x4, x0, 111
L0:
sub x5, x1, x2
andi x5, x4, 43
lw x6, 12(x0)
slt x3, x2, x3
lw x6, 4(x0)
sub x4, x2, x2
or x6, x4, x5
lw x5, 24(x0)
and x4, x4, x6
andi x5, x6, 57
beq x1, x1, L1
L1:
addi x3, x5, -20
and x6, x2, x2
lw x3, 24(x0)
slt x2, x5, x6
slt x1, x5, x5
andi x3, x2, 34
lw x3, 20(x0)
or x3, x3, x2
lw x6, 4(x0)
lw x1, 8(x0)
ori x5, x3, -12
beq x3, x1, L2
L2:
sw x4, 28(x0)
and x6, x5, x4
beq x2, x2, L3
addi x1, x6, -5
addi x4, x6, 2
L3:
sw x4, 28(x0)
lw x2, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
