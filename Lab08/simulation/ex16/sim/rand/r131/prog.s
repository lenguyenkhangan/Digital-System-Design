addi x1, x0, -10
addi x2, x0, -3
addi x3, x0, 48
addi x4, x0, 15
addi x5, x0, -39
addi x6, x0, 0
sw x3, 0(x0)
sw x1, 4(x0)
sw x4, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
lw x2, 28(x0)
jal x5, L0
addi x1, x0, 111
L0:
lw x4, 12(x0)
lw x6, 0(x0)
lw x4, 4(x0)
sw x1, 20(x0)
sub x5, x5, x4
jal x1, L1
addi x6, x0, 111
L1:
or x3, x1, x1
slt x1, x4, x5
slt x4, x6, x1
sw x4, 24(x0)
and x4, x2, x3
lw x3, 0(x0)
or x1, x2, x3
sw x2, 24(x0)
jal x1, L2
addi x1, x0, 111
L2:
andi x3, x4, -59
sub x6, x5, x2
ori x6, x1, 58
sub x5, x6, x5
sw x4, 28(x0)
slt x1, x6, x2
sub x3, x2, x1
andi x5, x4, 57
beq x5, x5, L3
addi x1, x5, -6
L3:
and x2, x1, x1
add x6, x5, x2
lw x3, 20(x0)
lw x1, 8(x0)
and x5, x4, x2
or x4, x2, x3
and x4, x2, x1
and x3, x6, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
