addi x1, x0, -6
addi x2, x0, 45
addi x3, x0, 0
addi x4, x0, -15
addi x5, x0, 35
addi x6, x0, 41
sw x3, 0(x0)
sw x1, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x2, 28(x0)
sw x4, 0(x0)
slti x6, x6, -5
jal x0, L0
addi x5, x0, 111
L0:
or x4, x6, x3
and x1, x4, x2
sw x1, 0(x0)
lw x5, 8(x0)
beq x1, x5, L1
L1:
add x4, x5, x6
sw x2, 8(x0)
lw x6, 24(x0)
slt x1, x6, x5
slti x4, x3, 34
addi x1, x4, 49
lw x3, 12(x0)
ori x1, x6, -9
andi x3, x3, 24
and x1, x2, x3
or x2, x6, x3
beq x1, x6, L2
addi x6, x4, -8
addi x3, x2, -4
L2:
add x2, x6, x2
beq x3, x5, L3
addi x2, x2, 9
addi x5, x4, -9
L3:
beq x5, x3, L4
L4:
beq x1, x1, L5
L5:
jal x4, L6
addi x1, x0, 111
L6:
sw x3, 24(x0)
sub x1, x1, x2
lw x4, 16(x0)
ori x3, x4, -47
beq x1, x4, L7
addi x5, x1, 2
L7:
slt x4, x4, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
