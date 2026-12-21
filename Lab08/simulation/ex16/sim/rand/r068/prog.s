addi x1, x0, 44
addi x2, x0, 9
addi x3, x0, 38
addi x4, x0, 45
addi x5, x0, 14
addi x6, x0, -36
sw x5, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x6, 28(x0)
slt x5, x3, x2
lw x1, 28(x0)
slt x3, x1, x1
or x2, x1, x5
addi x4, x5, -27
addi x3, x2, 58
add x5, x6, x3
add x4, x4, x4
beq x4, x2, L0
addi x1, x1, 4
addi x4, x2, -2
L0:
and x6, x3, x6
sw x5, 12(x0)
slti x4, x4, 33
beq x1, x1, L1
addi x5, x1, 5
addi x2, x5, -1
L1:
ori x2, x3, -36
sw x3, 8(x0)
jal x2, L2
addi x5, x0, 111
L2:
addi x5, x3, 0
lw x3, 8(x0)
sub x4, x3, x6
lw x4, 20(x0)
slti x1, x4, -60
beq x3, x5, L3
addi x3, x6, -6
L3:
slt x5, x6, x4
lw x2, 16(x0)
lw x4, 4(x0)
lw x4, 20(x0)
sw x5, 8(x0)
and x4, x1, x1
slti x3, x4, -26
slt x5, x3, x6
beq x3, x2, L4
addi x6, x3, 0
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
