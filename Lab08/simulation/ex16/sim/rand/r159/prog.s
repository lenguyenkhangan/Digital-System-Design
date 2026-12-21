addi x1, x0, 0
addi x2, x0, -29
addi x3, x0, 36
addi x4, x0, 7
addi x5, x0, -19
addi x6, x0, 16
sw x2, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
or x4, x2, x4
lw x3, 20(x0)
or x6, x5, x2
andi x6, x1, 23
sw x2, 12(x0)
ori x2, x5, -60
sub x2, x4, x5
lw x1, 4(x0)
or x2, x6, x6
add x4, x1, x5
add x6, x2, x6
ori x4, x3, 6
beq x3, x3, L0
L0:
slti x5, x6, -34
add x5, x1, x1
sw x6, 16(x0)
andi x6, x6, -15
sw x5, 20(x0)
sw x4, 8(x0)
or x1, x6, x3
jal x3, L1
addi x6, x0, 111
L1:
lw x3, 8(x0)
beq x2, x2, L2
addi x1, x3, 2
addi x4, x2, 7
L2:
or x6, x3, x6
slt x3, x3, x6
or x3, x1, x6
lw x6, 0(x0)
ori x3, x5, -31
sw x1, 12(x0)
slti x1, x3, -52
addi x5, x4, 53
beq x1, x6, L3
addi x6, x4, -7
L3:
beq x3, x2, L4
addi x1, x1, -3
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
