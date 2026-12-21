addi x1, x0, -15
addi x2, x0, 20
addi x3, x0, -50
addi x4, x0, -28
addi x5, x0, -43
addi x6, x0, 3
sw x3, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x4, 20(x0)
sw x3, 24(x0)
sw x4, 28(x0)
add x4, x5, x4
sub x1, x4, x3
slt x2, x6, x3
or x4, x2, x1
beq x5, x6, L0
addi x1, x4, 9
addi x5, x4, -6
L0:
lw x4, 24(x0)
sw x6, 0(x0)
sw x4, 20(x0)
beq x1, x2, L1
L1:
addi x1, x1, 56
sw x1, 28(x0)
lw x6, 12(x0)
ori x2, x2, 27
ori x2, x4, 30
add x1, x3, x4
sub x2, x5, x5
addi x6, x2, -56
slt x6, x6, x1
sub x1, x2, x2
add x4, x4, x4
lw x1, 4(x0)
and x4, x4, x2
or x5, x4, x2
jal x5, L2
addi x6, x0, 111
L2:
lw x5, 12(x0)
and x5, x2, x5
sw x1, 28(x0)
and x6, x5, x3
add x2, x1, x5
lw x4, 8(x0)
beq x1, x6, L3
addi x1, x6, -1
L3:
lw x3, 28(x0)
add x3, x1, x4
sw x6, 24(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
