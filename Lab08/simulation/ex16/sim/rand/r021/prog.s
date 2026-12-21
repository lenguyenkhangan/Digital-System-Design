addi x1, x0, -29
addi x2, x0, 3
addi x3, x0, 38
addi x4, x0, 3
addi x5, x0, 31
addi x6, x0, -14
sw x4, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x5, 12(x0)
sw x2, 16(x0)
sw x5, 20(x0)
sw x5, 24(x0)
sw x2, 28(x0)
sw x5, 24(x0)
add x2, x2, x6
slti x6, x4, -56
jal x1, L0
addi x6, x0, 111
L0:
jal x6, L1
addi x1, x0, 111
L1:
slt x1, x4, x2
lw x4, 8(x0)
lw x4, 12(x0)
add x6, x5, x6
sub x4, x5, x4
and x2, x5, x4
and x4, x5, x4
jal x0, L2
addi x1, x0, 111
L2:
or x6, x4, x1
sub x5, x6, x5
addi x3, x5, -18
lw x6, 20(x0)
sw x1, 8(x0)
sub x2, x4, x3
lw x6, 12(x0)
addi x2, x6, 24
andi x4, x6, -23
slti x4, x4, -50
sw x6, 16(x0)
add x2, x2, x4
beq x2, x2, L3
addi x6, x4, -8
addi x3, x2, 7
L3:
beq x1, x2, L4
addi x2, x3, 4
L4:
ori x4, x3, -29
sw x6, 8(x0)
jal x3, L5
addi x6, x0, 111
L5:
or x5, x4, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
