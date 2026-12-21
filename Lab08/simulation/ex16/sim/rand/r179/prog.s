addi x1, x0, -25
addi x2, x0, -35
addi x3, x0, -42
addi x4, x0, -43
addi x5, x0, 16
addi x6, x0, -12
sw x4, 0(x0)
sw x1, 4(x0)
sw x5, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x3, 28(x0)
and x4, x6, x2
beq x5, x5, L0
addi x2, x2, -3
L0:
add x1, x1, x4
sw x6, 0(x0)
jal x5, L1
addi x1, x0, 111
L1:
jal x3, L2
addi x2, x0, 111
L2:
slt x2, x6, x1
slti x6, x1, 50
ori x1, x4, -38
lw x6, 4(x0)
add x1, x2, x2
beq x1, x3, L3
L3:
slt x3, x6, x6
beq x2, x6, L4
addi x2, x2, -4
L4:
andi x5, x3, -10
sw x6, 8(x0)
sub x1, x5, x2
slt x3, x1, x1
sw x6, 12(x0)
jal x1, L5
addi x4, x0, 111
L5:
and x2, x6, x5
ori x5, x2, 10
lw x3, 0(x0)
and x3, x5, x5
lw x2, 24(x0)
lw x4, 8(x0)
addi x2, x2, 31
beq x4, x5, L6
L6:
lw x4, 16(x0)
lw x6, 0(x0)
sub x5, x6, x2
lw x1, 4(x0)
sub x3, x2, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
