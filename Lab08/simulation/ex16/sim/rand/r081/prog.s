addi x1, x0, 14
addi x2, x0, 8
addi x3, x0, -7
addi x4, x0, 21
addi x5, x0, 18
addi x6, x0, -1
sw x4, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
beq x6, x3, L0
L0:
sub x2, x5, x1
andi x3, x5, 20
sub x2, x6, x4
lw x1, 24(x0)
slt x3, x6, x3
or x1, x2, x1
lw x3, 28(x0)
slt x2, x1, x2
lw x4, 24(x0)
slti x2, x1, -3
sub x3, x1, x6
add x4, x4, x3
andi x6, x1, -40
or x6, x6, x6
lw x3, 0(x0)
ori x5, x4, -16
slt x4, x3, x4
sw x6, 0(x0)
andi x2, x6, 1
sub x3, x5, x2
lw x2, 12(x0)
jal x6, L1
addi x2, x0, 111
L1:
jal x6, L2
addi x3, x0, 111
L2:
sw x4, 16(x0)
andi x4, x1, 30
beq x5, x5, L3
addi x4, x2, -3
addi x6, x1, 4
L3:
and x6, x4, x1
lw x4, 12(x0)
or x4, x4, x4
sw x6, 28(x0)
sw x3, 16(x0)
sw x2, 20(x0)
beq x3, x2, L4
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
