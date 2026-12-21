addi x1, x0, -16
addi x2, x0, 3
addi x3, x0, 12
addi x4, x0, -18
addi x5, x0, -40
addi x6, x0, -12
sw x3, 0(x0)
sw x1, 4(x0)
sw x1, 8(x0)
sw x4, 12(x0)
sw x1, 16(x0)
sw x1, 20(x0)
sw x3, 24(x0)
sw x1, 28(x0)
jal x5, L0
addi x1, x0, 111
L0:
or x6, x2, x2
add x4, x2, x6
beq x3, x3, L1
addi x6, x3, -6
L1:
slti x1, x3, 1
andi x1, x4, 25
slt x1, x2, x4
slti x2, x4, -28
slti x5, x1, -49
beq x1, x5, L2
addi x6, x6, 7
addi x3, x3, 0
L2:
add x1, x5, x3
ori x1, x1, 7
andi x2, x3, -7
ori x2, x1, 58
add x5, x2, x1
sub x2, x4, x5
or x6, x6, x6
beq x6, x3, L3
addi x4, x4, -4
L3:
lw x1, 24(x0)
sub x3, x4, x5
sw x5, 0(x0)
lw x5, 28(x0)
lw x5, 12(x0)
beq x2, x1, L4
L4:
and x3, x5, x6
sw x6, 24(x0)
slti x6, x4, 32
addi x4, x2, -43
slt x6, x3, x1
or x3, x2, x1
slt x2, x6, x1
lw x6, 4(x0)
sw x2, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
