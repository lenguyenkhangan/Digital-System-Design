addi x1, x0, -14
addi x2, x0, -25
addi x3, x0, 49
addi x4, x0, -36
addi x5, x0, 18
addi x6, x0, -36
sw x3, 0(x0)
sw x5, 4(x0)
sw x3, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x3, 28(x0)
andi x5, x5, -54
slt x2, x4, x6
sub x2, x2, x5
beq x6, x6, L0
addi x1, x6, -3
L0:
ori x5, x2, -5
sub x4, x3, x5
slti x6, x3, 49
beq x5, x6, L1
L1:
beq x5, x3, L2
addi x5, x6, 9
addi x2, x1, -7
L2:
andi x3, x1, -52
jal x6, L3
addi x4, x0, 111
L3:
sub x3, x3, x4
lw x5, 4(x0)
and x1, x3, x5
slti x5, x2, 63
lw x6, 20(x0)
addi x1, x2, -25
jal x0, L4
addi x4, x0, 111
L4:
slti x2, x1, 60
or x6, x2, x1
add x6, x4, x5
sw x6, 12(x0)
slt x3, x2, x6
or x5, x3, x1
lw x2, 20(x0)
beq x3, x2, L5
addi x5, x1, 1
addi x5, x3, 6
L5:
or x1, x1, x2
jal x4, L6
addi x6, x0, 111
L6:
lw x4, 12(x0)
addi x6, x5, 9
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
