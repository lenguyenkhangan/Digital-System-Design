addi x1, x0, 8
addi x2, x0, 24
addi x3, x0, 17
addi x4, x0, -46
addi x5, x0, -19
addi x6, x0, -14
sw x6, 0(x0)
sw x6, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x2, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x6, 28(x0)
andi x1, x5, -49
lw x5, 0(x0)
and x5, x3, x1
jal x0, L0
addi x5, x0, 111
L0:
beq x4, x1, L1
addi x6, x3, -2
L1:
lw x3, 16(x0)
lw x3, 12(x0)
andi x5, x1, -62
sub x5, x3, x1
sw x1, 28(x0)
jal x3, L2
addi x5, x0, 111
L2:
beq x1, x1, L3
L3:
lw x2, 4(x0)
sw x5, 0(x0)
slti x5, x2, -15
add x3, x3, x6
add x3, x2, x2
sub x1, x5, x2
ori x4, x4, -1
sub x6, x4, x1
lw x2, 16(x0)
and x6, x6, x4
ori x1, x5, 57
slt x6, x5, x1
beq x1, x5, L4
addi x3, x6, -6
L4:
add x5, x5, x5
sub x3, x1, x2
ori x1, x1, -13
add x5, x4, x4
lw x2, 28(x0)
or x4, x4, x3
slt x5, x4, x3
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
