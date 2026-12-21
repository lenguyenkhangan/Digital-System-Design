addi x1, x0, 11
addi x2, x0, 45
addi x3, x0, -15
addi x4, x0, -32
addi x5, x0, 23
addi x6, x0, 20
sw x1, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x6, 24(x0)
sw x1, 28(x0)
addi x2, x3, 38
lw x5, 12(x0)
sub x2, x6, x2
lw x4, 0(x0)
sw x3, 20(x0)
slt x1, x6, x4
and x3, x1, x6
lw x2, 16(x0)
jal x4, L0
addi x6, x0, 111
L0:
beq x1, x4, L1
addi x6, x1, 1
L1:
slti x3, x5, 16
beq x3, x5, L2
addi x6, x5, -1
addi x1, x5, -6
L2:
slt x4, x2, x3
sw x3, 0(x0)
slt x6, x2, x1
add x4, x5, x2
lw x2, 4(x0)
and x2, x1, x4
jal x5, L3
addi x2, x0, 111
L3:
sw x1, 20(x0)
add x6, x2, x2
beq x2, x3, L4
addi x5, x2, 8
addi x5, x1, -6
L4:
sub x3, x5, x2
slti x1, x4, 24
add x4, x4, x5
slt x3, x5, x4
beq x1, x1, L5
addi x3, x2, -8
addi x5, x5, 4
L5:
slt x2, x3, x5
andi x1, x6, 51
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
