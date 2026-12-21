addi x1, x0, 25
addi x2, x0, 50
addi x3, x0, 16
addi x4, x0, -16
addi x5, x0, -45
addi x6, x0, 38
sw x4, 0(x0)
sw x6, 4(x0)
sw x2, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
sub x6, x3, x5
sw x6, 28(x0)
and x1, x3, x1
lw x1, 12(x0)
addi x1, x2, 0
lw x3, 28(x0)
andi x1, x6, -16
beq x5, x4, L0
L0:
lw x6, 16(x0)
beq x5, x4, L1
addi x3, x2, 7
L1:
sub x6, x2, x1
slt x3, x2, x5
sub x5, x4, x2
sub x1, x3, x4
slt x6, x5, x2
or x6, x3, x4
sw x5, 12(x0)
ori x4, x1, 35
slti x6, x5, 57
sw x6, 24(x0)
lw x1, 4(x0)
lw x5, 4(x0)
sw x6, 24(x0)
ori x6, x3, 27
andi x2, x6, 28
beq x6, x5, L2
addi x5, x2, 6
addi x5, x1, 1
L2:
sw x5, 12(x0)
or x1, x5, x1
or x1, x4, x4
beq x1, x3, L3
L3:
slt x5, x3, x1
slt x1, x1, x3
add x5, x4, x3
and x2, x3, x4
ori x5, x6, 43
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
