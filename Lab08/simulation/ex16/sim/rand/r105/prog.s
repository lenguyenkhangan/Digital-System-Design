addi x1, x0, 25
addi x2, x0, -6
addi x3, x0, 24
addi x4, x0, -37
addi x5, x0, -50
addi x6, x0, -11
sw x5, 0(x0)
sw x5, 4(x0)
sw x3, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
or x4, x3, x2
lw x4, 12(x0)
lw x2, 16(x0)
and x3, x5, x1
sw x6, 24(x0)
jal x6, L0
addi x4, x0, 111
L0:
sw x5, 16(x0)
jal x5, L1
addi x4, x0, 111
L1:
sub x6, x3, x5
beq x4, x4, L2
addi x5, x1, 8
L2:
and x1, x5, x2
sw x5, 8(x0)
lw x1, 4(x0)
sub x3, x3, x6
lw x3, 4(x0)
beq x1, x4, L3
L3:
andi x5, x3, -53
and x2, x2, x1
and x5, x2, x5
slt x1, x4, x6
andi x4, x1, -28
sw x1, 28(x0)
sw x6, 20(x0)
or x1, x2, x3
and x1, x2, x2
beq x1, x6, L4
L4:
beq x6, x1, L5
addi x1, x3, -7
addi x6, x3, 5
L5:
slti x6, x4, -64
sub x2, x3, x4
add x2, x1, x6
add x4, x5, x6
lw x1, 28(x0)
ori x4, x1, 54
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
