addi x1, x0, 16
addi x2, x0, 4
addi x3, x0, -16
addi x4, x0, 50
addi x5, x0, 44
addi x6, x0, 34
sw x4, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x5, 24(x0)
sw x3, 28(x0)
add x3, x6, x5
addi x6, x2, 42
or x3, x2, x1
beq x4, x6, L0
addi x4, x1, -8
L0:
andi x5, x5, -31
lw x3, 8(x0)
sw x1, 16(x0)
andi x4, x1, -25
slt x3, x4, x5
beq x6, x4, L1
addi x4, x6, -2
L1:
slt x2, x5, x3
sw x6, 12(x0)
sw x3, 0(x0)
sw x1, 24(x0)
slt x4, x5, x1
lw x3, 28(x0)
slt x3, x4, x2
sub x2, x2, x3
sw x4, 8(x0)
jal x2, L2
addi x6, x0, 111
L2:
lw x1, 24(x0)
and x1, x4, x3
add x6, x1, x2
sw x4, 16(x0)
beq x5, x2, L3
addi x4, x3, -3
addi x2, x1, -3
L3:
lw x4, 12(x0)
lw x1, 28(x0)
jal x2, L4
addi x5, x0, 111
L4:
slti x3, x3, 56
sw x1, 0(x0)
lw x2, 20(x0)
addi x6, x1, -30
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
