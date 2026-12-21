addi x1, x0, -50
addi x2, x0, 6
addi x3, x0, -47
addi x4, x0, 13
addi x5, x0, -4
addi x6, x0, -42
sw x2, 0(x0)
sw x2, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x4, 20(x0)
sw x6, 24(x0)
sw x3, 28(x0)
lw x1, 20(x0)
slti x6, x3, -60
addi x1, x6, 9
ori x3, x1, 54
sub x5, x1, x1
lw x2, 28(x0)
or x2, x4, x1
slt x6, x2, x1
andi x2, x3, 30
lw x5, 24(x0)
beq x1, x2, L0
addi x2, x6, -7
addi x3, x6, -1
L0:
slti x2, x4, 47
and x2, x4, x5
sw x6, 20(x0)
add x6, x5, x6
lw x1, 20(x0)
beq x1, x4, L1
addi x2, x4, -4
addi x4, x4, 4
L1:
sub x4, x5, x3
sw x4, 20(x0)
add x6, x4, x4
beq x6, x1, L2
L2:
add x1, x1, x5
jal x2, L3
addi x6, x0, 111
L3:
add x3, x5, x3
sw x1, 28(x0)
add x3, x4, x4
beq x1, x1, L4
addi x2, x6, 1
L4:
add x3, x1, x6
jal x6, L5
addi x4, x0, 111
L5:
lw x3, 16(x0)
add x5, x3, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
