addi x1, x0, 26
addi x2, x0, 0
addi x3, x0, -45
addi x4, x0, 32
addi x5, x0, -25
addi x6, x0, 36
sw x2, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x5, 24(x0)
sw x5, 28(x0)
add x3, x3, x2
addi x4, x6, -4
lw x1, 0(x0)
sub x5, x6, x6
slt x5, x1, x4
lw x6, 12(x0)
beq x6, x4, L0
L0:
lw x5, 12(x0)
and x6, x1, x2
lw x2, 28(x0)
beq x1, x6, L1
L1:
sw x1, 4(x0)
ori x3, x3, 32
addi x5, x2, -24
slti x5, x2, -64
jal x0, L2
addi x3, x0, 111
L2:
beq x5, x2, L3
L3:
ori x4, x3, 0
sub x3, x2, x6
slti x6, x2, 30
sw x3, 4(x0)
lw x6, 24(x0)
jal x3, L4
addi x3, x0, 111
L4:
beq x3, x2, L5
L5:
lw x3, 8(x0)
sw x3, 0(x0)
add x2, x5, x3
and x6, x4, x6
sw x3, 24(x0)
sw x4, 28(x0)
and x1, x3, x1
and x2, x3, x5
or x5, x3, x3
addi x2, x4, 51
beq x6, x1, L6
L6:
or x6, x6, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
