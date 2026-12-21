addi x1, x0, -32
addi x2, x0, 6
addi x3, x0, -6
addi x4, x0, 26
addi x5, x0, -30
addi x6, x0, -20
sw x2, 0(x0)
sw x6, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x3, 24(x0)
sw x1, 28(x0)
and x6, x4, x6
slt x4, x6, x3
sw x3, 28(x0)
or x6, x3, x6
lw x1, 4(x0)
sub x4, x3, x3
jal x2, L0
addi x1, x0, 111
L0:
and x6, x6, x5
beq x3, x2, L1
addi x3, x3, -9
addi x5, x6, -4
L1:
jal x6, L2
addi x1, x0, 111
L2:
lw x5, 24(x0)
sub x1, x1, x6
andi x4, x4, 30
sw x5, 12(x0)
lw x6, 4(x0)
andi x1, x3, 61
slti x1, x2, -14
and x2, x3, x4
ori x2, x2, 0
and x1, x1, x5
slti x1, x6, 15
lw x6, 24(x0)
sw x5, 16(x0)
and x2, x3, x6
lw x2, 4(x0)
beq x5, x5, L3
addi x5, x2, 9
L3:
addi x6, x4, 59
lw x4, 28(x0)
lw x4, 4(x0)
and x1, x4, x2
or x2, x3, x6
andi x1, x3, -49
add x3, x3, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
