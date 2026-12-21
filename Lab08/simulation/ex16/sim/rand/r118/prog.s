addi x1, x0, 41
addi x2, x0, 30
addi x3, x0, -27
addi x4, x0, -11
addi x5, x0, -38
addi x6, x0, 39
sw x3, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x4, 28(x0)
andi x5, x3, -63
beq x2, x4, L0
addi x1, x5, -8
L0:
slti x6, x3, 47
add x2, x3, x6
jal x1, L1
addi x1, x0, 111
L1:
beq x3, x4, L2
L2:
add x3, x3, x2
jal x0, L3
addi x2, x0, 111
L3:
lw x1, 12(x0)
lw x5, 8(x0)
addi x4, x2, -8
add x2, x1, x6
sw x1, 28(x0)
and x4, x6, x2
lw x3, 24(x0)
add x5, x1, x2
andi x6, x4, 60
add x1, x6, x4
slti x5, x2, 16
slt x4, x4, x6
and x6, x4, x5
ori x5, x1, 16
or x5, x5, x5
slt x1, x2, x6
lw x4, 4(x0)
beq x3, x2, L4
addi x2, x1, 7
addi x6, x1, 0
L4:
add x3, x6, x1
lw x6, 0(x0)
slt x5, x4, x5
slti x6, x4, 25
and x1, x6, x1
beq x5, x6, L5
addi x2, x6, -4
addi x3, x4, -1
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
