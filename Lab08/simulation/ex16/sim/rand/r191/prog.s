addi x1, x0, 47
addi x2, x0, 17
addi x3, x0, 50
addi x4, x0, 20
addi x5, x0, 15
addi x6, x0, 14
sw x2, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x4, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
beq x4, x3, L0
addi x3, x1, -7
L0:
lw x3, 20(x0)
beq x3, x3, L1
L1:
slt x6, x6, x6
or x6, x5, x3
lw x4, 24(x0)
addi x3, x1, -6
andi x4, x3, -61
and x6, x1, x1
lw x4, 0(x0)
jal x0, L2
addi x5, x0, 111
L2:
or x6, x1, x6
ori x1, x2, -10
beq x2, x2, L3
addi x1, x4, 5
addi x6, x3, -1
L3:
slt x6, x3, x5
beq x5, x1, L4
addi x4, x1, -1
L4:
jal x6, L5
addi x5, x0, 111
L5:
and x6, x5, x4
sw x3, 0(x0)
lw x2, 0(x0)
and x6, x1, x5
sub x1, x6, x1
sw x1, 0(x0)
ori x2, x5, -2
jal x2, L6
addi x4, x0, 111
L6:
or x1, x5, x1
and x2, x5, x3
add x4, x2, x5
sub x6, x5, x2
and x2, x5, x3
beq x1, x5, L7
addi x1, x3, -8
addi x2, x4, 6
L7:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
