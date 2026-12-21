addi x1, x0, 17
addi x2, x0, -5
addi x3, x0, 24
addi x4, x0, -47
addi x5, x0, -21
addi x6, x0, -47
sw x4, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x1, 24(x0)
sw x5, 28(x0)
ori x2, x1, -64
sw x1, 20(x0)
or x5, x6, x1
beq x6, x3, L0
addi x4, x3, -3
L0:
sub x5, x2, x5
andi x4, x5, -1
lw x1, 4(x0)
sw x1, 16(x0)
beq x2, x4, L1
addi x4, x1, 7
L1:
lw x4, 20(x0)
sub x3, x2, x2
add x1, x3, x5
slti x3, x4, 15
sw x6, 28(x0)
or x6, x1, x3
and x2, x6, x4
ori x6, x3, -50
add x1, x5, x3
beq x4, x2, L2
addi x6, x6, -5
L2:
slti x2, x6, -27
sub x3, x5, x2
slt x4, x6, x5
slti x4, x1, 62
lw x2, 24(x0)
slti x5, x3, 54
or x5, x6, x3
lw x5, 12(x0)
add x5, x6, x3
or x1, x4, x4
beq x2, x5, L3
addi x3, x1, 1
addi x3, x6, 0
L3:
sw x6, 0(x0)
or x2, x4, x5
slt x1, x6, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
