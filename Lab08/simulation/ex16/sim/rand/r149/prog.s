addi x1, x0, -41
addi x2, x0, -38
addi x3, x0, -18
addi x4, x0, -2
addi x5, x0, -33
addi x6, x0, -33
sw x1, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x5, 12(x0)
sw x1, 16(x0)
sw x4, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
sub x1, x2, x4
or x1, x2, x1
and x4, x3, x4
lw x2, 0(x0)
sub x4, x2, x3
slt x6, x5, x3
and x2, x6, x6
sub x4, x3, x2
and x1, x6, x5
lw x5, 0(x0)
or x4, x1, x6
add x6, x2, x1
lw x5, 4(x0)
andi x5, x6, -37
add x6, x6, x1
slt x1, x4, x6
add x5, x4, x3
sub x3, x3, x3
jal x0, L0
addi x1, x0, 111
L0:
beq x1, x4, L1
addi x3, x2, -9
L1:
and x2, x1, x3
add x3, x2, x3
sub x3, x3, x2
jal x6, L2
addi x2, x0, 111
L2:
sub x2, x6, x3
or x2, x3, x4
beq x2, x5, L3
L3:
slt x5, x4, x6
add x1, x4, x4
jal x0, L4
addi x2, x0, 111
L4:
andi x3, x1, 9
ori x2, x6, 13
sub x6, x3, x6
add x3, x2, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
