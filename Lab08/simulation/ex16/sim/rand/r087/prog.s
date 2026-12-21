addi x1, x0, -32
addi x2, x0, 44
addi x3, x0, -26
addi x4, x0, 19
addi x5, x0, -37
addi x6, x0, -15
sw x3, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
slt x4, x1, x4
lw x6, 12(x0)
add x2, x6, x5
slt x6, x3, x4
lw x4, 28(x0)
or x3, x2, x5
sw x1, 16(x0)
slt x3, x1, x6
jal x1, L0
addi x5, x0, 111
L0:
beq x1, x3, L1
addi x2, x6, 4
L1:
or x5, x3, x2
sub x4, x2, x5
beq x6, x3, L2
L2:
jal x3, L3
addi x6, x0, 111
L3:
lw x2, 24(x0)
sw x5, 12(x0)
beq x3, x1, L4
addi x6, x2, 2
addi x2, x1, -9
L4:
sub x1, x1, x4
and x3, x2, x5
addi x3, x4, -17
andi x6, x3, 42
and x4, x6, x3
lw x4, 8(x0)
slt x3, x6, x2
lw x3, 8(x0)
add x1, x5, x4
sw x1, 16(x0)
sw x6, 28(x0)
sub x1, x1, x2
and x2, x1, x6
beq x4, x3, L5
L5:
lw x5, 24(x0)
lw x1, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
