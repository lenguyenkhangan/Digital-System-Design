addi x1, x0, 23
addi x2, x0, 4
addi x3, x0, 17
addi x4, x0, -43
addi x5, x0, 5
addi x6, x0, 13
sw x2, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x2, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
add x1, x6, x5
and x5, x3, x5
ori x6, x1, -57
lw x1, 20(x0)
slti x2, x3, -39
lw x6, 24(x0)
add x5, x5, x5
beq x2, x2, L0
addi x3, x5, 9
addi x2, x5, -9
L0:
beq x4, x6, L1
L1:
or x3, x2, x6
sub x4, x4, x6
andi x4, x3, 23
slti x4, x2, -49
beq x6, x3, L2
addi x6, x5, 7
L2:
and x3, x3, x1
addi x2, x5, -43
slti x1, x5, -18
jal x6, L3
addi x4, x0, 111
L3:
sub x5, x3, x1
slti x1, x6, -16
addi x5, x5, -60
jal x6, L4
addi x6, x0, 111
L4:
and x6, x4, x4
andi x2, x5, -54
sw x4, 16(x0)
beq x5, x4, L5
addi x2, x6, 2
addi x3, x5, -4
L5:
andi x4, x2, 44
or x3, x1, x4
andi x4, x1, -41
jal x1, L6
addi x1, x0, 111
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
