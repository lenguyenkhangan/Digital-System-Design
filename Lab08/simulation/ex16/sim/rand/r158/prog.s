addi x1, x0, 37
addi x2, x0, -22
addi x3, x0, -37
addi x4, x0, -43
addi x5, x0, 3
addi x6, x0, 22
sw x3, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x1, 16(x0)
sw x1, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
ori x1, x1, -56
sub x1, x4, x6
add x3, x5, x6
beq x1, x6, L0
L0:
jal x3, L1
addi x5, x0, 111
L1:
and x3, x5, x6
slt x3, x6, x3
jal x6, L2
addi x3, x0, 111
L2:
andi x1, x4, 20
slti x2, x5, 49
sub x3, x2, x1
and x2, x2, x3
beq x4, x4, L3
addi x1, x1, -6
addi x1, x1, 4
L3:
beq x3, x2, L4
L4:
sub x6, x4, x4
lw x4, 12(x0)
ori x6, x1, -47
and x2, x3, x6
sw x1, 24(x0)
sub x4, x1, x6
addi x6, x4, -17
lw x1, 20(x0)
slt x2, x4, x5
add x6, x5, x1
slt x2, x2, x1
or x5, x1, x6
sw x1, 0(x0)
sw x6, 0(x0)
jal x2, L5
addi x3, x0, 111
L5:
sw x1, 12(x0)
add x3, x1, x4
andi x1, x5, -43
lw x5, 0(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
