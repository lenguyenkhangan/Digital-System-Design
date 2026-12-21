addi x1, x0, 28
addi x2, x0, -23
addi x3, x0, 8
addi x4, x0, 14
addi x5, x0, 41
addi x6, x0, 11
sw x6, 0(x0)
sw x5, 4(x0)
sw x3, 8(x0)
sw x6, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
beq x6, x2, L0
addi x6, x1, -4
L0:
sub x2, x4, x2
and x3, x5, x6
ori x4, x1, -25
or x6, x5, x4
addi x2, x6, 50
lw x4, 12(x0)
beq x1, x6, L1
L1:
sw x4, 20(x0)
sub x1, x4, x4
sw x5, 20(x0)
lw x6, 12(x0)
andi x3, x2, 13
or x6, x4, x1
or x3, x2, x6
and x4, x5, x2
or x5, x4, x4
sub x2, x5, x3
sw x3, 24(x0)
beq x2, x5, L2
L2:
lw x5, 16(x0)
or x3, x5, x5
jal x2, L3
addi x2, x0, 111
L3:
sw x1, 0(x0)
lw x4, 24(x0)
jal x6, L4
addi x6, x0, 111
L4:
lw x6, 20(x0)
add x3, x4, x5
ori x3, x1, -44
beq x5, x5, L5
L5:
lw x1, 24(x0)
slti x6, x6, -31
add x1, x4, x4
beq x1, x4, L6
addi x4, x2, 7
addi x6, x5, -8
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
