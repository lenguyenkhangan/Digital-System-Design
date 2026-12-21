addi x1, x0, 24
addi x2, x0, -26
addi x3, x0, 19
addi x4, x0, -5
addi x5, x0, 9
addi x6, x0, -44
sw x6, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x5, 12(x0)
sw x2, 16(x0)
sw x3, 20(x0)
sw x4, 24(x0)
sw x6, 28(x0)
sw x1, 16(x0)
and x1, x4, x5
or x3, x2, x6
ori x1, x4, -10
and x5, x6, x3
add x4, x2, x4
slti x6, x4, -9
ori x3, x1, -62
sub x2, x1, x4
and x2, x4, x6
beq x4, x2, L0
addi x5, x3, -4
L0:
lw x6, 4(x0)
or x3, x5, x6
sw x6, 28(x0)
sw x2, 12(x0)
lw x5, 4(x0)
jal x1, L1
addi x1, x0, 111
L1:
addi x6, x3, -15
sub x3, x1, x3
slt x2, x4, x1
jal x3, L2
addi x6, x0, 111
L2:
jal x6, L3
addi x4, x0, 111
L3:
beq x6, x5, L4
L4:
sw x4, 12(x0)
addi x5, x3, -30
or x6, x3, x4
lw x6, 4(x0)
and x6, x1, x2
sub x1, x4, x6
lw x6, 12(x0)
and x5, x5, x3
lw x6, 24(x0)
add x3, x1, x2
slti x3, x6, -51
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
