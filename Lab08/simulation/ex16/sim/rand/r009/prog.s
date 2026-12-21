addi x1, x0, 9
addi x2, x0, 28
addi x3, x0, -3
addi x4, x0, -16
addi x5, x0, -33
addi x6, x0, -27
sw x6, 0(x0)
sw x1, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
slti x5, x6, -21
lw x4, 8(x0)
slt x1, x1, x2
beq x1, x6, L0
addi x6, x1, 0
L0:
add x2, x6, x4
sw x3, 20(x0)
sw x1, 24(x0)
add x4, x4, x2
add x6, x1, x5
and x5, x2, x2
add x1, x2, x5
andi x5, x4, 43
slt x2, x6, x1
add x5, x6, x1
and x6, x5, x2
lw x5, 24(x0)
jal x5, L1
addi x1, x0, 111
L1:
lw x6, 4(x0)
beq x5, x3, L2
addi x2, x4, -3
L2:
jal x4, L3
addi x5, x0, 111
L3:
sub x4, x1, x2
ori x3, x1, -38
slti x1, x1, 63
add x2, x5, x6
ori x2, x1, 30
and x3, x2, x6
add x2, x3, x2
lw x1, 28(x0)
add x4, x3, x5
jal x4, L4
addi x5, x0, 111
L4:
and x1, x6, x5
lw x1, 8(x0)
lw x4, 16(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
