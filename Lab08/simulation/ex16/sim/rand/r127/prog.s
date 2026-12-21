addi x1, x0, -45
addi x2, x0, 29
addi x3, x0, 24
addi x4, x0, 22
addi x5, x0, -38
addi x6, x0, -47
sw x1, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x6, 28(x0)
beq x4, x1, L0
addi x3, x5, -6
L0:
beq x1, x1, L1
addi x5, x3, 2
addi x1, x4, -4
L1:
lw x6, 16(x0)
add x1, x3, x5
sub x5, x1, x3
addi x6, x4, 0
slt x5, x6, x6
or x2, x4, x2
jal x0, L2
addi x1, x0, 111
L2:
ori x5, x2, -11
slti x4, x1, -63
slti x6, x2, 8
slt x1, x4, x2
lw x5, 16(x0)
jal x3, L3
addi x3, x0, 111
L3:
jal x1, L4
addi x2, x0, 111
L4:
jal x2, L5
addi x1, x0, 111
L5:
beq x3, x3, L6
L6:
ori x6, x3, -58
slt x2, x1, x1
and x3, x1, x4
or x2, x3, x3
ori x4, x2, -21
and x5, x4, x1
ori x3, x6, -14
or x4, x2, x4
beq x6, x6, L7
addi x1, x5, 2
addi x6, x4, -3
L7:
beq x2, x4, L8
L8:
beq x3, x2, L9
L9:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
