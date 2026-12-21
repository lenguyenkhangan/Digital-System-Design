addi x1, x0, -44
addi x2, x0, 38
addi x3, x0, 30
addi x4, x0, -24
addi x5, x0, 14
addi x6, x0, -25
sw x4, 0(x0)
sw x4, 4(x0)
sw x5, 8(x0)
sw x3, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x1, 24(x0)
sw x2, 28(x0)
add x3, x6, x5
addi x1, x6, -27
andi x1, x1, -64
lw x4, 12(x0)
andi x2, x4, 3
ori x6, x6, -4
slt x6, x6, x1
and x6, x3, x6
beq x4, x4, L0
addi x6, x2, -2
L0:
lw x4, 24(x0)
lw x3, 20(x0)
andi x2, x1, -20
and x1, x5, x3
beq x3, x6, L1
addi x2, x5, 9
L1:
or x5, x3, x6
lw x6, 24(x0)
lw x6, 0(x0)
sw x4, 16(x0)
add x5, x2, x4
sub x6, x2, x4
lw x3, 16(x0)
add x1, x4, x4
andi x5, x2, 63
jal x4, L2
addi x3, x0, 111
L2:
jal x4, L3
addi x3, x0, 111
L3:
slti x6, x3, 60
slti x5, x4, 39
lw x4, 20(x0)
andi x6, x1, 35
lw x5, 8(x0)
sub x5, x5, x5
and x6, x4, x1
jal x2, L4
addi x6, x0, 111
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
