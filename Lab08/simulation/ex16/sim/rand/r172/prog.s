addi x1, x0, -5
addi x2, x0, -26
addi x3, x0, -23
addi x4, x0, -12
addi x5, x0, -5
addi x6, x0, 44
sw x1, 0(x0)
sw x4, 4(x0)
sw x4, 8(x0)
sw x5, 12(x0)
sw x4, 16(x0)
sw x2, 20(x0)
sw x5, 24(x0)
sw x6, 28(x0)
lw x1, 4(x0)
sw x2, 12(x0)
addi x3, x3, -1
sw x6, 28(x0)
jal x6, L0
addi x4, x0, 111
L0:
addi x3, x1, 38
lw x4, 24(x0)
or x3, x5, x2
lw x4, 8(x0)
beq x3, x3, L1
L1:
addi x2, x2, -58
ori x2, x3, -37
sub x1, x1, x6
lw x5, 20(x0)
slti x3, x6, -3
sw x3, 12(x0)
sub x1, x6, x4
lw x3, 24(x0)
slt x5, x5, x3
ori x3, x5, -59
ori x2, x2, 1
addi x5, x4, -40
sub x3, x2, x2
and x3, x6, x6
or x5, x2, x3
beq x3, x4, L2
addi x2, x2, 1
addi x5, x5, 1
L2:
slti x4, x3, -17
sub x5, x1, x5
ori x5, x4, -21
and x2, x2, x1
andi x2, x5, 22
addi x3, x4, 10
or x6, x1, x4
and x1, x2, x3
lw x4, 4(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
