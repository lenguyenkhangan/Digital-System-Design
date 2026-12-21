addi x1, x0, -37
addi x2, x0, 28
addi x3, x0, 39
addi x4, x0, 46
addi x5, x0, 33
addi x6, x0, 17
sw x2, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x6, 28(x0)
slti x4, x6, -34
and x3, x3, x3
sw x2, 8(x0)
addi x6, x3, -47
and x3, x1, x1
or x4, x4, x5
beq x6, x6, L0
L0:
andi x6, x6, -40
lw x4, 12(x0)
and x5, x2, x4
ori x1, x1, 7
add x2, x6, x4
lw x5, 28(x0)
jal x4, L1
addi x3, x0, 111
L1:
addi x4, x4, 1
slti x2, x4, -47
slti x4, x6, -60
sw x1, 20(x0)
lw x3, 20(x0)
slt x2, x1, x6
addi x3, x1, -56
slt x1, x1, x5
add x3, x3, x1
jal x3, L2
addi x5, x0, 111
L2:
and x2, x2, x5
slt x3, x1, x5
lw x2, 12(x0)
slt x4, x2, x4
addi x3, x4, -1
lw x4, 4(x0)
add x1, x2, x2
lw x2, 28(x0)
addi x5, x4, 1
lw x5, 8(x0)
andi x1, x2, -27
and x2, x6, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
