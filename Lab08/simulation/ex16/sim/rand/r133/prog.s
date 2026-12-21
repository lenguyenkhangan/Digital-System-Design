addi x1, x0, 13
addi x2, x0, -5
addi x3, x0, 11
addi x4, x0, -9
addi x5, x0, 48
addi x6, x0, 28
sw x3, 0(x0)
sw x5, 4(x0)
sw x6, 8(x0)
sw x5, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x6, 28(x0)
and x3, x6, x3
sub x4, x5, x4
and x2, x1, x4
beq x2, x3, L0
L0:
ori x2, x5, -43
beq x3, x4, L1
L1:
jal x0, L2
addi x4, x0, 111
L2:
beq x3, x1, L3
addi x4, x4, -1
L3:
addi x5, x5, 37
ori x5, x2, -5
slti x4, x3, 30
andi x1, x2, 30
add x1, x2, x1
lw x2, 12(x0)
ori x2, x6, 13
add x6, x5, x4
lw x2, 4(x0)
add x3, x1, x6
lw x2, 28(x0)
ori x5, x4, -8
addi x6, x6, 50
slt x1, x4, x2
ori x3, x1, 55
lw x2, 24(x0)
sub x2, x3, x1
and x2, x5, x6
and x4, x5, x6
lw x4, 4(x0)
slti x4, x5, -2
slti x6, x5, -56
and x3, x1, x3
sub x6, x6, x6
beq x5, x2, L4
addi x3, x5, 4
addi x3, x6, 5
L4:
ori x2, x2, 14
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
