addi x1, x0, -11
addi x2, x0, -14
addi x3, x0, 23
addi x4, x0, -31
addi x5, x0, -17
addi x6, x0, -21
sw x4, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
or x2, x6, x1
sw x3, 8(x0)
addi x5, x5, 13
sub x5, x2, x3
ori x1, x2, -12
lw x2, 4(x0)
addi x4, x3, -40
add x5, x6, x1
slt x4, x6, x3
andi x6, x4, 22
lw x4, 24(x0)
add x3, x5, x2
beq x4, x5, L0
L0:
addi x1, x5, 45
beq x5, x6, L1
addi x6, x2, -7
addi x2, x3, 4
L1:
sw x6, 12(x0)
andi x1, x4, -61
add x3, x4, x3
beq x3, x2, L2
addi x5, x5, -4
addi x5, x3, -1
L2:
jal x4, L3
addi x2, x0, 111
L3:
addi x6, x2, -35
lw x2, 28(x0)
lw x1, 12(x0)
slti x5, x6, 14
and x2, x5, x3
sw x6, 24(x0)
slt x5, x1, x4
beq x6, x3, L4
addi x5, x1, -8
L4:
sub x5, x5, x6
sw x1, 8(x0)
sw x1, 0(x0)
sw x2, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
