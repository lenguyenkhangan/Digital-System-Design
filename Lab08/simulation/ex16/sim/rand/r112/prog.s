addi x1, x0, 11
addi x2, x0, 35
addi x3, x0, 24
addi x4, x0, 29
addi x5, x0, -12
addi x6, x0, 39
sw x4, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x5, 24(x0)
sw x4, 28(x0)
or x5, x2, x6
andi x3, x2, 51
ori x4, x5, -59
or x6, x2, x3
lw x1, 4(x0)
beq x6, x5, L0
addi x1, x3, 4
L0:
sw x5, 24(x0)
sub x6, x5, x1
lw x2, 8(x0)
andi x2, x5, -47
slt x6, x5, x1
add x3, x1, x4
ori x5, x5, -47
and x6, x6, x1
beq x3, x4, L1
addi x3, x5, -3
L1:
lw x1, 8(x0)
sw x4, 4(x0)
sub x4, x5, x5
addi x4, x3, 46
jal x5, L2
addi x3, x0, 111
L2:
or x1, x5, x4
sw x3, 0(x0)
lw x2, 28(x0)
slti x4, x6, -31
or x2, x5, x5
sub x3, x3, x3
and x2, x4, x2
or x5, x4, x2
and x1, x6, x6
sub x2, x1, x5
beq x3, x5, L3
L3:
lw x4, 24(x0)
lw x6, 28(x0)
sub x5, x4, x6
addi x6, x1, -6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
