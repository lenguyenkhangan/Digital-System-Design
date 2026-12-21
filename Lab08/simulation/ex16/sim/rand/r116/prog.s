addi x1, x0, 45
addi x2, x0, 26
addi x3, x0, 19
addi x4, x0, 42
addi x5, x0, -12
addi x6, x0, -49
sw x6, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x3, 28(x0)
addi x5, x4, 51
add x5, x3, x4
jal x4, L0
addi x2, x0, 111
L0:
lw x3, 4(x0)
slti x5, x2, 3
jal x4, L1
addi x6, x0, 111
L1:
sub x6, x6, x6
add x5, x6, x1
lw x3, 20(x0)
addi x2, x6, 34
sub x1, x3, x1
add x3, x1, x4
add x3, x5, x4
lw x2, 28(x0)
slti x5, x4, 10
add x5, x1, x6
and x3, x3, x5
slt x4, x3, x3
and x2, x2, x4
add x1, x5, x1
sub x1, x5, x6
and x3, x2, x6
lw x3, 0(x0)
slti x2, x5, 62
and x4, x4, x1
beq x1, x6, L2
addi x5, x1, -6
L2:
sw x5, 24(x0)
andi x1, x4, 44
sub x1, x6, x5
sub x5, x5, x1
slt x5, x3, x1
or x4, x3, x2
sw x3, 12(x0)
add x4, x4, x1
beq x6, x6, L3
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
