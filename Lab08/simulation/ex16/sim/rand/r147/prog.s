addi x1, x0, 27
addi x2, x0, 32
addi x3, x0, -31
addi x4, x0, 0
addi x5, x0, 6
addi x6, x0, 28
sw x4, 0(x0)
sw x2, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x4, 20(x0)
sw x4, 24(x0)
sw x6, 28(x0)
and x3, x1, x4
sub x6, x6, x5
jal x0, L0
addi x4, x0, 111
L0:
beq x1, x3, L1
addi x2, x2, -8
addi x2, x3, -1
L1:
sw x6, 12(x0)
andi x2, x5, -42
add x3, x5, x3
jal x4, L2
addi x1, x0, 111
L2:
and x2, x1, x6
slti x2, x3, 55
slti x4, x1, -43
or x3, x3, x2
andi x5, x5, 25
sw x6, 4(x0)
andi x1, x1, 12
slti x4, x2, 26
beq x6, x4, L3
L3:
slt x1, x5, x5
lw x5, 24(x0)
lw x5, 12(x0)
and x1, x1, x6
sub x3, x6, x4
jal x1, L4
addi x4, x0, 111
L4:
slti x3, x1, 45
beq x2, x4, L5
L5:
ori x6, x3, -35
beq x2, x5, L6
addi x6, x5, -7
L6:
ori x2, x1, 57
ori x4, x5, -51
or x6, x6, x5
jal x6, L7
addi x4, x0, 111
L7:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
