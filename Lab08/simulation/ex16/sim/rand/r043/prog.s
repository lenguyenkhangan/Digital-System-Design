addi x1, x0, -46
addi x2, x0, -14
addi x3, x0, 39
addi x4, x0, 47
addi x5, x0, -32
addi x6, x0, 9
sw x3, 0(x0)
sw x6, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
slt x4, x5, x3
beq x4, x4, L0
L0:
sub x1, x1, x4
or x5, x4, x2
andi x5, x3, 32
add x5, x1, x2
sw x1, 4(x0)
jal x6, L1
addi x1, x0, 111
L1:
and x5, x4, x6
sub x6, x6, x4
slt x1, x3, x1
slt x6, x2, x6
and x5, x6, x1
slti x6, x3, -54
ori x4, x5, -32
lw x6, 16(x0)
slt x5, x4, x4
sub x1, x1, x1
lw x3, 28(x0)
or x6, x4, x3
sub x1, x1, x6
sw x2, 24(x0)
or x5, x4, x3
sub x2, x5, x2
lw x1, 16(x0)
or x2, x2, x4
add x4, x5, x1
slt x5, x5, x5
beq x5, x3, L2
addi x2, x2, 5
L2:
sw x1, 4(x0)
lw x1, 24(x0)
sub x4, x1, x1
slt x3, x3, x3
sub x5, x2, x6
or x1, x1, x3
lw x3, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
