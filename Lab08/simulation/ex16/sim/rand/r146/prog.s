addi x1, x0, -33
addi x2, x0, -33
addi x3, x0, 29
addi x4, x0, -8
addi x5, x0, 48
addi x6, x0, -42
sw x2, 0(x0)
sw x5, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
andi x5, x6, 9
beq x1, x1, L0
addi x1, x4, -5
L0:
lw x5, 12(x0)
beq x4, x6, L1
addi x4, x4, 6
L1:
beq x5, x2, L2
addi x6, x6, 9
L2:
and x2, x1, x2
slti x3, x4, 19
add x3, x4, x3
or x4, x6, x3
lw x5, 28(x0)
or x3, x1, x6
slti x4, x2, -52
sw x2, 24(x0)
slt x3, x5, x6
lw x5, 12(x0)
beq x3, x5, L3
L3:
andi x5, x3, 61
sub x2, x1, x2
sw x1, 0(x0)
add x5, x4, x4
sw x1, 12(x0)
sub x3, x1, x1
slt x2, x1, x1
lw x1, 24(x0)
lw x5, 28(x0)
addi x6, x5, -34
or x5, x4, x2
andi x4, x4, 39
slt x4, x6, x5
ori x4, x2, -19
add x5, x3, x1
sub x4, x3, x5
lw x6, 12(x0)
sub x5, x4, x5
lw x6, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
