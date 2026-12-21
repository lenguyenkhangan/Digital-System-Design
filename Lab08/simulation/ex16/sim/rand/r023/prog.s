addi x1, x0, 49
addi x2, x0, -13
addi x3, x0, -40
addi x4, x0, -48
addi x5, x0, 25
addi x6, x0, -11
sw x4, 0(x0)
sw x4, 4(x0)
sw x5, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x3, 28(x0)
addi x2, x5, -37
add x6, x4, x4
addi x6, x4, -12
sw x6, 8(x0)
lw x6, 20(x0)
jal x5, L0
addi x1, x0, 111
L0:
sw x4, 28(x0)
lw x2, 20(x0)
lw x5, 4(x0)
and x4, x1, x5
beq x5, x3, L1
L1:
or x3, x5, x3
addi x3, x2, 62
slt x5, x2, x6
add x4, x2, x4
sub x4, x4, x1
sw x2, 0(x0)
ori x4, x6, -60
jal x1, L2
addi x1, x0, 111
L2:
and x5, x2, x4
sub x1, x5, x5
lw x5, 4(x0)
slti x1, x4, -22
beq x4, x1, L3
addi x6, x6, -2
addi x5, x3, 4
L3:
addi x5, x5, 8
slt x6, x2, x3
lw x4, 4(x0)
sub x6, x5, x1
beq x4, x6, L4
addi x1, x3, 3
L4:
sub x2, x6, x4
sw x6, 28(x0)
lw x1, 16(x0)
andi x6, x5, 12
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
