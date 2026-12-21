addi x1, x0, -16
addi x2, x0, 0
addi x3, x0, 19
addi x4, x0, 40
addi x5, x0, 3
addi x6, x0, -3
sw x3, 0(x0)
sw x5, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x1, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x2, 28(x0)
beq x4, x2, L0
L0:
beq x1, x2, L1
addi x5, x2, -4
L1:
sub x3, x5, x2
add x1, x3, x1
lw x2, 16(x0)
beq x5, x1, L2
addi x4, x6, -6
L2:
slt x4, x5, x3
lw x4, 20(x0)
beq x3, x6, L3
addi x1, x5, -8
addi x4, x2, -6
L3:
lw x1, 16(x0)
add x6, x1, x5
jal x4, L4
addi x2, x0, 111
L4:
sub x4, x4, x6
sw x2, 24(x0)
sw x3, 28(x0)
and x2, x5, x5
sw x3, 4(x0)
slti x3, x3, -62
sub x6, x1, x3
ori x3, x3, 25
beq x1, x2, L5
addi x2, x2, -4
addi x6, x1, 5
L5:
or x1, x6, x6
slt x1, x1, x2
lw x6, 16(x0)
sub x3, x1, x3
or x3, x4, x4
addi x4, x4, -46
sub x3, x4, x2
lw x3, 20(x0)
slti x6, x5, -2
ori x1, x3, -1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
