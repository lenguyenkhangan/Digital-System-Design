addi x1, x0, -27
addi x2, x0, -35
addi x3, x0, 34
addi x4, x0, 7
addi x5, x0, -8
addi x6, x0, -20
sw x2, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x4, 20(x0)
sw x3, 24(x0)
sw x4, 28(x0)
beq x3, x6, L0
L0:
sub x6, x2, x2
slt x6, x3, x5
and x6, x4, x2
or x3, x4, x2
ori x5, x5, 5
ori x3, x5, 58
andi x5, x2, -16
or x6, x4, x2
andi x5, x1, 2
slti x3, x6, -42
addi x4, x2, -1
lw x5, 24(x0)
sw x5, 0(x0)
jal x4, L1
addi x4, x0, 111
L1:
sw x4, 8(x0)
and x4, x6, x6
and x3, x6, x5
beq x6, x5, L2
L2:
beq x2, x2, L3
addi x6, x6, 4
addi x1, x5, 8
L3:
addi x4, x5, 1
slti x4, x4, 42
sw x2, 8(x0)
jal x4, L4
addi x1, x0, 111
L4:
sw x5, 8(x0)
jal x3, L5
addi x1, x0, 111
L5:
sub x5, x6, x2
beq x5, x3, L6
L6:
and x1, x5, x3
lw x4, 24(x0)
lw x6, 24(x0)
sw x3, 24(x0)
and x2, x3, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
