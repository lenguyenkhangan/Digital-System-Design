addi x1, x0, -23
addi x2, x0, -10
addi x3, x0, 13
addi x4, x0, -26
addi x5, x0, 0
addi x6, x0, 3
sw x5, 0(x0)
sw x2, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x2, 28(x0)
and x4, x4, x4
or x6, x6, x3
sw x6, 12(x0)
beq x4, x1, L0
addi x5, x1, 0
L0:
sub x4, x2, x3
beq x1, x6, L1
L1:
ori x5, x6, 62
andi x4, x5, -61
slt x6, x4, x5
beq x3, x6, L2
L2:
slti x2, x2, 58
sub x5, x5, x6
and x2, x5, x5
add x4, x1, x3
beq x4, x3, L3
L3:
lw x5, 4(x0)
jal x6, L4
addi x1, x0, 111
L4:
sub x1, x4, x2
sw x3, 0(x0)
slt x2, x4, x6
and x1, x5, x3
slt x2, x6, x5
and x2, x4, x3
lw x2, 20(x0)
sw x4, 12(x0)
addi x5, x3, -15
ori x6, x1, 4
ori x5, x2, -42
sw x6, 16(x0)
lw x6, 28(x0)
and x4, x3, x4
add x5, x1, x6
jal x2, L5
addi x6, x0, 111
L5:
ori x3, x5, 51
slt x2, x6, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
