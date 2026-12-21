addi x1, x0, 11
addi x2, x0, 16
addi x3, x0, -25
addi x4, x0, 42
addi x5, x0, 21
addi x6, x0, 42
sw x6, 0(x0)
sw x6, 4(x0)
sw x2, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x1, 24(x0)
sw x4, 28(x0)
or x2, x5, x5
jal x5, L0
addi x6, x0, 111
L0:
sw x6, 16(x0)
lw x6, 20(x0)
beq x3, x6, L1
addi x2, x6, 7
L1:
and x6, x5, x3
slti x5, x1, -7
sub x2, x6, x1
and x3, x2, x6
sub x6, x2, x3
lw x1, 12(x0)
slt x5, x1, x6
sw x5, 4(x0)
slt x2, x2, x2
beq x5, x5, L2
L2:
lw x3, 24(x0)
beq x3, x1, L3
L3:
beq x4, x4, L4
addi x5, x1, -8
addi x3, x1, -8
L4:
sub x2, x1, x6
slti x2, x6, -49
slt x5, x4, x5
lw x1, 20(x0)
or x3, x4, x4
sw x3, 12(x0)
andi x6, x4, 54
lw x3, 16(x0)
add x4, x5, x5
sw x5, 0(x0)
lw x5, 0(x0)
beq x5, x2, L5
addi x3, x2, 1
addi x1, x1, -3
L5:
jal x2, L6
addi x6, x0, 111
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
