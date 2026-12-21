addi x1, x0, -18
addi x2, x0, -9
addi x3, x0, -25
addi x4, x0, -20
addi x5, x0, -26
addi x6, x0, -36
sw x3, 0(x0)
sw x4, 4(x0)
sw x5, 8(x0)
sw x5, 12(x0)
sw x2, 16(x0)
sw x2, 20(x0)
sw x5, 24(x0)
sw x6, 28(x0)
lw x1, 28(x0)
sub x2, x5, x4
and x1, x1, x5
addi x2, x2, -44
sw x4, 4(x0)
and x6, x6, x2
sw x4, 4(x0)
beq x1, x3, L0
addi x6, x5, -6
L0:
slt x5, x1, x4
beq x2, x2, L1
addi x4, x4, -5
addi x4, x1, -8
L1:
and x6, x1, x6
sw x3, 28(x0)
add x4, x6, x6
or x5, x1, x1
beq x5, x1, L2
L2:
sw x6, 0(x0)
or x6, x4, x1
jal x3, L3
addi x2, x0, 111
L3:
sw x2, 8(x0)
or x2, x6, x5
jal x5, L4
addi x4, x0, 111
L4:
slti x3, x5, 42
sub x3, x3, x4
add x4, x1, x1
lw x1, 4(x0)
andi x6, x1, -37
jal x4, L5
addi x5, x0, 111
L5:
lw x4, 24(x0)
sw x5, 20(x0)
or x2, x3, x3
jal x5, L6
addi x5, x0, 111
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
