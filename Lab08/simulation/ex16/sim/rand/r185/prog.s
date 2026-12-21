addi x1, x0, -36
addi x2, x0, -31
addi x3, x0, -31
addi x4, x0, -12
addi x5, x0, 25
addi x6, x0, 12
sw x4, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x2, 12(x0)
sw x1, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
sub x5, x1, x6
sw x5, 16(x0)
slti x2, x6, 24
sw x2, 8(x0)
ori x1, x4, -52
lw x2, 4(x0)
beq x3, x4, L0
addi x2, x6, -4
L0:
slti x4, x3, -51
ori x4, x3, -49
sub x1, x3, x3
jal x6, L1
addi x2, x0, 111
L1:
add x5, x6, x2
slt x5, x1, x2
sub x4, x3, x3
lw x4, 8(x0)
jal x4, L2
addi x2, x0, 111
L2:
sw x6, 24(x0)
sw x6, 24(x0)
or x5, x6, x5
ori x1, x1, -10
slt x4, x5, x4
and x6, x1, x5
jal x6, L3
addi x6, x0, 111
L3:
or x2, x3, x6
ori x4, x5, 12
sw x6, 12(x0)
add x4, x2, x6
or x6, x2, x2
andi x5, x3, -36
sw x1, 20(x0)
addi x6, x5, -63
beq x5, x6, L4
L4:
jal x1, L5
addi x2, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
