addi x1, x0, 48
addi x2, x0, -38
addi x3, x0, -47
addi x4, x0, -16
addi x5, x0, -48
addi x6, x0, 18
sw x6, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x2, 28(x0)
jal x3, L0
addi x1, x0, 111
L0:
beq x5, x2, L1
addi x4, x6, 5
addi x3, x1, 8
L1:
addi x4, x2, 49
lw x2, 24(x0)
lw x5, 28(x0)
lw x3, 8(x0)
lw x4, 28(x0)
lw x2, 28(x0)
beq x5, x6, L2
addi x5, x3, 9
L2:
and x6, x3, x4
beq x3, x4, L3
L3:
sw x3, 8(x0)
sw x4, 4(x0)
and x4, x1, x2
jal x3, L4
addi x6, x0, 111
L4:
lw x6, 24(x0)
lw x6, 12(x0)
and x3, x2, x5
or x3, x4, x6
lw x1, 8(x0)
lw x2, 12(x0)
add x5, x3, x4
lw x6, 4(x0)
add x4, x3, x2
slt x4, x1, x5
andi x6, x5, -7
or x5, x4, x6
jal x2, L5
addi x2, x0, 111
L5:
slt x3, x5, x5
add x2, x3, x3
sub x1, x6, x1
lw x5, 0(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
