addi x1, x0, 37
addi x2, x0, 27
addi x3, x0, -39
addi x4, x0, 29
addi x5, x0, 35
addi x6, x0, 45
sw x6, 0(x0)
sw x5, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
jal x4, L0
addi x6, x0, 111
L0:
slti x2, x1, -45
slti x3, x6, 29
lw x5, 12(x0)
ori x1, x1, -47
lw x2, 20(x0)
andi x1, x6, 15
lw x5, 0(x0)
sub x6, x2, x4
or x5, x6, x1
ori x5, x6, -3
and x6, x2, x3
sub x2, x1, x5
lw x6, 16(x0)
ori x5, x2, -30
slt x6, x2, x4
ori x6, x1, -47
slti x1, x2, 50
add x2, x1, x3
slt x2, x6, x4
lw x3, 0(x0)
sw x2, 16(x0)
lw x3, 0(x0)
slt x4, x2, x3
add x2, x6, x3
sw x4, 8(x0)
lw x5, 16(x0)
lw x1, 0(x0)
lw x3, 4(x0)
ori x2, x2, -14
sub x2, x3, x1
beq x1, x3, L1
addi x2, x1, -9
L1:
jal x6, L2
addi x2, x0, 111
L2:
add x6, x4, x5
lw x1, 24(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
