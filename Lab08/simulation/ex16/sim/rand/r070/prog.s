addi x1, x0, -35
addi x2, x0, -13
addi x3, x0, 39
addi x4, x0, 8
addi x5, x0, 7
addi x6, x0, -33
sw x3, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
lw x4, 4(x0)
addi x3, x4, -41
add x3, x3, x2
add x1, x4, x6
add x5, x2, x5
sw x1, 16(x0)
sub x5, x3, x1
sw x6, 4(x0)
lw x4, 28(x0)
beq x5, x5, L0
addi x2, x6, -6
addi x3, x6, 2
L0:
sw x5, 4(x0)
sub x4, x1, x1
add x1, x3, x6
beq x6, x2, L1
L1:
beq x3, x6, L2
L2:
slt x3, x5, x2
lw x3, 20(x0)
add x3, x5, x1
ori x1, x4, 43
sw x1, 24(x0)
slt x6, x5, x1
beq x5, x2, L3
L3:
add x5, x6, x4
slti x4, x4, 27
slt x3, x3, x2
andi x5, x3, 49
slt x2, x3, x4
andi x5, x1, 49
sw x6, 20(x0)
or x6, x6, x3
sw x5, 8(x0)
beq x6, x1, L4
addi x2, x1, -9
addi x1, x2, -7
L4:
slt x1, x5, x4
jal x3, L5
addi x1, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
