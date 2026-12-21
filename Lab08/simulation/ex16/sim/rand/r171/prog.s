addi x1, x0, 50
addi x2, x0, 21
addi x3, x0, -1
addi x4, x0, 2
addi x5, x0, -35
addi x6, x0, 25
sw x4, 0(x0)
sw x6, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
slt x2, x2, x5
slt x1, x2, x1
lw x6, 20(x0)
sw x6, 28(x0)
slt x2, x5, x4
andi x5, x1, -62
add x4, x6, x3
jal x5, L0
addi x6, x0, 111
L0:
ori x5, x4, 50
beq x5, x6, L1
L1:
andi x3, x3, -60
lw x1, 0(x0)
andi x6, x2, -54
sw x5, 12(x0)
slti x2, x4, -62
or x4, x4, x6
slt x1, x1, x1
slt x1, x3, x4
or x1, x2, x5
slt x6, x5, x5
sub x5, x5, x2
lw x2, 8(x0)
add x1, x1, x4
sub x3, x3, x4
sw x2, 4(x0)
jal x6, L2
addi x5, x0, 111
L2:
sub x1, x2, x6
add x1, x3, x1
or x4, x4, x6
lw x2, 24(x0)
and x2, x4, x4
beq x6, x3, L3
addi x1, x4, 6
L3:
ori x3, x1, -53
sw x5, 20(x0)
ori x2, x2, -49
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
