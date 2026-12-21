addi x1, x0, 20
addi x2, x0, -41
addi x3, x0, -6
addi x4, x0, 26
addi x5, x0, 27
addi x6, x0, -14
sw x1, 0(x0)
sw x5, 4(x0)
sw x3, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x1, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
sw x3, 4(x0)
jal x4, L0
addi x6, x0, 111
L0:
or x2, x2, x4
lw x6, 12(x0)
andi x4, x3, 41
jal x0, L1
addi x3, x0, 111
L1:
sw x6, 28(x0)
and x5, x1, x6
beq x2, x6, L2
addi x1, x5, 3
L2:
or x6, x6, x4
and x5, x6, x2
lw x6, 12(x0)
lw x1, 24(x0)
beq x4, x2, L3
addi x1, x1, -8
L3:
sw x1, 0(x0)
beq x1, x2, L4
L4:
lw x3, 0(x0)
lw x3, 8(x0)
or x6, x2, x1
beq x2, x6, L5
addi x2, x3, -2
addi x1, x5, -6
L5:
sw x3, 12(x0)
lw x1, 16(x0)
addi x2, x3, 47
and x4, x4, x1
slt x2, x2, x3
ori x6, x5, -14
beq x4, x2, L6
addi x2, x4, -4
addi x6, x5, 1
L6:
add x1, x6, x4
lw x6, 16(x0)
sub x3, x2, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
