addi x1, x0, 33
addi x2, x0, 11
addi x3, x0, 39
addi x4, x0, -15
addi x5, x0, -14
addi x6, x0, -25
sw x1, 0(x0)
sw x1, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x4, 28(x0)
slt x2, x4, x1
lw x5, 0(x0)
lw x3, 28(x0)
sub x5, x3, x5
lw x5, 24(x0)
sw x6, 4(x0)
slt x6, x2, x3
jal x4, L0
addi x2, x0, 111
L0:
add x5, x5, x4
add x4, x4, x3
and x3, x2, x4
beq x5, x2, L1
L1:
add x6, x4, x5
add x1, x4, x3
add x5, x6, x6
add x4, x3, x5
addi x3, x2, -64
addi x3, x2, -56
addi x4, x6, -18
beq x6, x1, L2
addi x2, x2, 3
addi x2, x6, 1
L2:
sw x1, 8(x0)
sub x1, x3, x2
beq x4, x1, L3
L3:
slti x3, x1, -23
and x4, x2, x4
lw x5, 20(x0)
jal x1, L4
addi x4, x0, 111
L4:
lw x5, 12(x0)
addi x3, x1, 38
beq x2, x2, L5
addi x6, x6, -9
addi x2, x4, -8
L5:
addi x5, x4, -8
slt x5, x2, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
