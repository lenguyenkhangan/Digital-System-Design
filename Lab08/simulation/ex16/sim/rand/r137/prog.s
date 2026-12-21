addi x1, x0, -41
addi x2, x0, -27
addi x3, x0, 2
addi x4, x0, -9
addi x5, x0, -26
addi x6, x0, -21
sw x4, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x4, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
ori x4, x5, -64
lw x6, 28(x0)
beq x3, x2, L0
addi x4, x3, 1
L0:
lw x6, 4(x0)
lw x6, 12(x0)
slt x3, x5, x5
addi x3, x1, 34
andi x6, x1, 21
slt x5, x4, x2
lw x2, 16(x0)
lw x4, 24(x0)
lw x5, 4(x0)
sub x1, x6, x1
slt x3, x6, x2
or x5, x3, x6
jal x1, L1
addi x2, x0, 111
L1:
lw x4, 4(x0)
sw x3, 24(x0)
lw x6, 0(x0)
sw x3, 20(x0)
jal x6, L2
addi x3, x0, 111
L2:
jal x2, L3
addi x4, x0, 111
L3:
beq x4, x1, L4
addi x6, x5, -5
addi x1, x2, -3
L4:
or x3, x1, x6
lw x6, 24(x0)
and x2, x5, x2
and x3, x3, x3
ori x6, x3, 32
lw x3, 20(x0)
or x6, x3, x6
jal x0, L5
addi x6, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
