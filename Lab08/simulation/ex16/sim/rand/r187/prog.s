addi x1, x0, -6
addi x2, x0, 10
addi x3, x0, 25
addi x4, x0, -31
addi x5, x0, 24
addi x6, x0, -47
sw x5, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x2, 28(x0)
andi x3, x2, 0
sw x5, 20(x0)
slti x1, x3, 46
slti x2, x6, -18
and x5, x6, x3
slt x2, x6, x6
beq x4, x1, L0
addi x3, x3, 4
L0:
add x4, x6, x1
slt x3, x3, x3
sw x3, 28(x0)
or x4, x6, x3
sub x4, x5, x6
and x3, x1, x1
addi x1, x4, 38
or x4, x6, x4
andi x1, x5, 17
sub x4, x6, x1
and x1, x3, x6
beq x1, x6, L1
addi x6, x4, -6
L1:
jal x2, L2
addi x5, x0, 111
L2:
sub x3, x3, x1
andi x5, x6, -10
slt x6, x4, x4
lw x3, 24(x0)
beq x2, x1, L3
addi x2, x3, -6
addi x3, x4, -8
L3:
sw x4, 0(x0)
addi x5, x5, -51
sub x5, x1, x4
sub x3, x4, x1
andi x5, x4, 51
sw x1, 0(x0)
slt x4, x4, x3
lw x1, 20(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
