addi x1, x0, -24
addi x2, x0, -17
addi x3, x0, -1
addi x4, x0, -47
addi x5, x0, -26
addi x6, x0, -22
sw x4, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x3, 28(x0)
lw x1, 4(x0)
or x1, x4, x3
sw x5, 16(x0)
and x1, x4, x4
addi x5, x1, -16
beq x4, x5, L0
addi x4, x3, 0
addi x4, x6, 2
L0:
andi x5, x4, 12
beq x2, x6, L1
addi x6, x1, 3
addi x6, x4, 7
L1:
or x1, x1, x6
or x5, x5, x5
lw x6, 12(x0)
slt x4, x6, x2
beq x6, x2, L2
L2:
ori x5, x4, -9
sw x2, 8(x0)
beq x3, x3, L3
L3:
sub x2, x5, x1
add x1, x6, x1
sw x3, 16(x0)
lw x2, 16(x0)
ori x1, x4, -58
andi x2, x2, 63
or x2, x6, x2
beq x3, x3, L4
addi x4, x3, -8
addi x4, x2, 5
L4:
slt x5, x4, x5
slt x2, x1, x5
sub x1, x3, x4
lw x1, 0(x0)
jal x6, L5
addi x3, x0, 111
L5:
beq x1, x4, L6
addi x1, x6, -6
addi x2, x6, 1
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
