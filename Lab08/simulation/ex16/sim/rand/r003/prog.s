addi x1, x0, -20
addi x2, x0, 25
addi x3, x0, 19
addi x4, x0, -34
addi x5, x0, -3
addi x6, x0, 27
sw x4, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x4, 24(x0)
sw x3, 28(x0)
slti x2, x6, 37
lw x2, 8(x0)
beq x4, x6, L0
L0:
lw x1, 0(x0)
slt x1, x3, x4
lw x4, 24(x0)
lw x5, 20(x0)
and x2, x4, x2
jal x4, L1
addi x5, x0, 111
L1:
sw x5, 24(x0)
ori x3, x6, -23
lw x3, 4(x0)
lw x2, 16(x0)
or x1, x4, x6
add x1, x4, x2
slt x4, x1, x1
lw x1, 20(x0)
addi x3, x5, 15
add x1, x5, x5
beq x3, x5, L2
addi x2, x6, -8
L2:
jal x2, L3
addi x4, x0, 111
L3:
slt x5, x4, x6
lw x1, 16(x0)
ori x6, x6, 47
jal x3, L4
addi x1, x0, 111
L4:
sw x1, 24(x0)
lw x6, 20(x0)
ori x6, x3, 61
and x1, x6, x1
slt x4, x3, x5
and x3, x2, x3
sw x4, 4(x0)
sw x6, 8(x0)
sub x2, x6, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
