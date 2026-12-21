addi x1, x0, 1
addi x2, x0, -2
addi x3, x0, -25
addi x4, x0, 26
addi x5, x0, -28
addi x6, x0, -21
sw x2, 0(x0)
sw x2, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x6, 28(x0)
lw x1, 12(x0)
ori x5, x5, 35
beq x2, x4, L0
addi x2, x5, 1
addi x1, x6, 7
L0:
lw x1, 24(x0)
sub x5, x1, x4
slt x5, x1, x4
beq x4, x1, L1
addi x2, x2, -4
L1:
lw x4, 8(x0)
or x1, x2, x4
sub x4, x6, x1
sub x1, x4, x3
andi x2, x1, 49
or x4, x2, x3
beq x6, x6, L2
addi x6, x2, 4
addi x1, x1, -6
L2:
sub x2, x2, x4
beq x3, x4, L3
L3:
sw x2, 4(x0)
ori x1, x5, -9
or x3, x4, x4
sw x2, 0(x0)
beq x4, x4, L4
L4:
and x6, x2, x6
sub x6, x6, x3
sw x6, 12(x0)
or x4, x1, x4
jal x3, L5
addi x6, x0, 111
L5:
beq x5, x2, L6
addi x4, x3, 4
L6:
jal x4, L7
addi x6, x0, 111
L7:
lw x5, 28(x0)
add x3, x2, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
