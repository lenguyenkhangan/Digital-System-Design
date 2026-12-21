addi x1, x0, -25
addi x2, x0, 39
addi x3, x0, 28
addi x4, x0, -37
addi x5, x0, -9
addi x6, x0, -26
sw x2, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x2, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
sw x6, 28(x0)
lw x1, 4(x0)
slti x5, x6, -7
lw x2, 4(x0)
slt x2, x1, x4
add x6, x5, x2
beq x6, x3, L0
L0:
sub x1, x4, x2
sub x5, x2, x2
sub x6, x2, x3
ori x1, x2, 16
and x2, x6, x1
sub x5, x5, x2
jal x3, L1
addi x3, x0, 111
L1:
add x3, x1, x4
jal x5, L2
addi x5, x0, 111
L2:
ori x6, x6, -7
slti x6, x4, 23
lw x6, 24(x0)
lw x4, 16(x0)
andi x3, x5, 56
lw x4, 12(x0)
andi x2, x3, -15
addi x1, x1, -30
sw x1, 0(x0)
add x3, x5, x4
lw x1, 4(x0)
beq x2, x1, L3
L3:
beq x2, x2, L4
addi x2, x3, -6
L4:
lw x3, 12(x0)
sub x1, x6, x3
and x1, x2, x4
sub x6, x2, x1
sw x4, 8(x0)
sub x4, x4, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
