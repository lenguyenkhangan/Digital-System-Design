addi x1, x0, -44
addi x2, x0, 23
addi x3, x0, 41
addi x4, x0, 11
addi x5, x0, -38
addi x6, x0, 35
sw x6, 0(x0)
sw x4, 4(x0)
sw x4, 8(x0)
sw x1, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x4, 28(x0)
or x4, x1, x5
ori x5, x5, 19
add x5, x1, x6
jal x5, L0
addi x2, x0, 111
L0:
addi x4, x4, 8
addi x3, x4, -6
beq x2, x1, L1
L1:
andi x5, x3, 60
sw x2, 20(x0)
slt x1, x4, x2
add x5, x1, x5
jal x3, L2
addi x2, x0, 111
L2:
sub x2, x6, x1
lw x6, 4(x0)
add x5, x5, x4
and x1, x5, x5
or x4, x2, x3
add x5, x6, x5
slti x3, x3, 58
jal x1, L3
addi x2, x0, 111
L3:
addi x1, x3, -8
slt x2, x5, x3
slti x4, x2, 3
jal x4, L4
addi x3, x0, 111
L4:
lw x2, 8(x0)
lw x5, 20(x0)
add x2, x2, x2
beq x3, x3, L5
addi x6, x4, -4
L5:
andi x3, x1, -16
addi x2, x6, -40
jal x6, L6
addi x6, x0, 111
L6:
or x6, x6, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
