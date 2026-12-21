addi x1, x0, -1
addi x2, x0, 26
addi x3, x0, -19
addi x4, x0, 2
addi x5, x0, 11
addi x6, x0, 41
sw x3, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x6, 12(x0)
sw x1, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
add x1, x1, x5
or x6, x1, x5
beq x2, x3, L0
addi x3, x3, 7
L0:
and x4, x5, x4
beq x2, x2, L1
addi x4, x4, -2
L1:
and x2, x1, x4
sub x2, x3, x2
sw x1, 16(x0)
lw x1, 12(x0)
slt x5, x4, x3
beq x1, x3, L2
addi x4, x5, -8
L2:
or x1, x1, x1
addi x2, x5, -60
add x2, x6, x2
lw x5, 0(x0)
addi x2, x5, -61
add x2, x6, x1
and x5, x1, x1
jal x1, L3
addi x4, x0, 111
L3:
or x3, x2, x4
or x6, x3, x6
sub x3, x2, x5
beq x4, x6, L4
addi x6, x4, 0
addi x2, x2, 3
L4:
addi x4, x2, -19
or x4, x2, x5
sub x6, x3, x6
sub x4, x2, x5
lw x2, 8(x0)
add x4, x1, x1
lw x3, 12(x0)
slt x6, x2, x6
lw x5, 20(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
