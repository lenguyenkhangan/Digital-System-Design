addi x1, x0, -15
addi x2, x0, -50
addi x3, x0, -20
addi x4, x0, 38
addi x5, x0, 39
addi x6, x0, -9
sw x3, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x5, 12(x0)
sw x5, 16(x0)
sw x2, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
lw x2, 20(x0)
and x2, x1, x6
slt x1, x5, x1
sw x3, 24(x0)
addi x1, x6, 28
sw x4, 4(x0)
lw x6, 12(x0)
lw x6, 8(x0)
sw x6, 24(x0)
and x4, x5, x6
sub x6, x6, x4
lw x4, 24(x0)
ori x6, x5, 33
and x4, x3, x2
sw x6, 16(x0)
slt x2, x1, x4
beq x2, x6, L0
L0:
sub x4, x4, x6
beq x2, x3, L1
addi x1, x1, -1
addi x2, x4, -4
L1:
lw x2, 28(x0)
add x4, x6, x5
lw x1, 28(x0)
slti x3, x3, 21
slt x3, x6, x2
lw x1, 12(x0)
and x1, x6, x6
lw x5, 16(x0)
addi x4, x2, -48
lw x5, 12(x0)
andi x6, x3, -6
slti x6, x6, 33
beq x3, x4, L2
L2:
lw x6, 28(x0)
beq x2, x2, L3
L3:
lw x5, 28(x0)
slti x6, x3, 35
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
