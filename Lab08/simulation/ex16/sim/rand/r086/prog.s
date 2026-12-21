addi x1, x0, 49
addi x2, x0, -47
addi x3, x0, 21
addi x4, x0, -10
addi x5, x0, 45
addi x6, x0, -49
sw x1, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x4, 28(x0)
or x5, x1, x4
add x2, x2, x3
sw x3, 4(x0)
andi x1, x3, 62
sub x4, x4, x6
and x1, x4, x3
slti x6, x3, 41
slti x3, x2, 51
andi x1, x6, -40
sw x5, 0(x0)
jal x4, L0
addi x2, x0, 111
L0:
andi x1, x5, 20
lw x4, 12(x0)
slti x5, x6, -18
sw x6, 16(x0)
addi x1, x3, 1
slt x2, x4, x3
or x4, x4, x3
add x1, x2, x2
beq x1, x3, L1
addi x1, x4, 4
addi x4, x3, 9
L1:
lw x5, 8(x0)
slti x5, x5, -26
and x5, x3, x2
add x5, x1, x1
and x6, x3, x5
sub x2, x2, x3
add x3, x6, x1
sub x6, x5, x2
sub x5, x3, x5
addi x2, x4, -2
lw x5, 24(x0)
beq x2, x6, L2
addi x4, x4, -2
L2:
and x6, x2, x2
slt x3, x5, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
