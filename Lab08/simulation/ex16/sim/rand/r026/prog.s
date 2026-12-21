addi x1, x0, 45
addi x2, x0, -25
addi x3, x0, 34
addi x4, x0, -24
addi x5, x0, 5
addi x6, x0, 26
sw x5, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
slti x6, x4, -13
sw x2, 8(x0)
and x5, x4, x4
and x5, x1, x1
sw x5, 0(x0)
lw x4, 20(x0)
sw x4, 12(x0)
or x3, x2, x5
beq x5, x2, L0
L0:
add x2, x5, x5
add x2, x3, x5
beq x1, x4, L1
L1:
beq x4, x5, L2
L2:
add x1, x6, x2
jal x0, L3
addi x5, x0, 111
L3:
sw x4, 20(x0)
addi x5, x4, -53
slt x1, x5, x1
beq x4, x1, L4
addi x2, x5, -8
addi x6, x1, 4
L4:
and x4, x2, x1
add x1, x1, x5
beq x4, x5, L5
L5:
sw x3, 24(x0)
sub x1, x2, x4
or x2, x5, x5
addi x3, x6, -25
beq x1, x2, L6
addi x2, x3, -7
L6:
sub x3, x4, x4
lw x2, 4(x0)
sub x2, x2, x1
andi x2, x1, -22
beq x1, x4, L7
addi x5, x1, 4
L7:
lw x2, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
