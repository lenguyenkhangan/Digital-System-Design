addi x1, x0, -50
addi x2, x0, 38
addi x3, x0, 28
addi x4, x0, 18
addi x5, x0, 27
addi x6, x0, 34
sw x3, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x3, 28(x0)
andi x2, x5, 12
lw x2, 0(x0)
addi x3, x5, -37
slti x5, x1, 12
sw x5, 4(x0)
beq x5, x4, L0
addi x4, x4, 3
addi x6, x5, -9
L0:
slt x5, x6, x6
and x6, x2, x1
jal x1, L1
addi x6, x0, 111
L1:
beq x3, x1, L2
addi x6, x6, -3
L2:
add x6, x4, x3
add x4, x3, x5
slt x3, x4, x6
beq x3, x6, L3
addi x3, x6, -8
addi x1, x1, -3
L3:
beq x3, x6, L4
L4:
add x6, x4, x2
and x2, x4, x2
beq x2, x4, L5
addi x6, x4, -1
addi x4, x4, -8
L5:
sub x4, x4, x6
slt x5, x2, x2
addi x1, x4, 45
sw x6, 8(x0)
or x5, x2, x1
andi x3, x5, 34
lw x2, 24(x0)
jal x4, L6
addi x2, x0, 111
L6:
andi x2, x1, -51
beq x5, x4, L7
L7:
sub x5, x5, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
