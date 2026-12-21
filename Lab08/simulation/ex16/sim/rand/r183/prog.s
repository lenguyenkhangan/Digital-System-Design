addi x1, x0, -37
addi x2, x0, -39
addi x3, x0, 45
addi x4, x0, -50
addi x5, x0, -5
addi x6, x0, -12
sw x2, 0(x0)
sw x1, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
andi x5, x6, -61
addi x6, x6, 41
and x2, x1, x5
beq x4, x3, L0
addi x6, x3, 8
L0:
add x4, x3, x6
andi x1, x1, 2
add x6, x3, x6
beq x2, x5, L1
addi x1, x6, -9
addi x3, x5, -4
L1:
slt x1, x5, x3
sub x3, x4, x2
sw x6, 28(x0)
andi x2, x6, 16
sub x6, x3, x3
andi x2, x5, 44
add x3, x5, x3
or x5, x2, x4
sw x1, 24(x0)
lw x6, 28(x0)
slt x1, x1, x5
slti x2, x4, -41
and x3, x2, x4
or x1, x5, x5
add x3, x2, x5
and x5, x2, x2
or x1, x5, x6
jal x5, L2
addi x6, x0, 111
L2:
sub x5, x6, x5
beq x1, x4, L3
addi x5, x2, -6
addi x6, x6, -7
L3:
addi x6, x5, -44
or x4, x3, x6
beq x3, x2, L4
L4:
sub x3, x1, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
