addi x1, x0, 27
addi x2, x0, -42
addi x3, x0, 24
addi x4, x0, -31
addi x5, x0, -5
addi x6, x0, -1
sw x3, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x4, 28(x0)
sub x6, x1, x6
lw x1, 12(x0)
ori x6, x5, 55
or x1, x2, x2
lw x2, 28(x0)
beq x6, x1, L0
addi x4, x6, 8
L0:
slti x3, x4, -24
ori x5, x6, 25
andi x5, x5, 18
add x4, x3, x5
and x4, x2, x4
add x1, x2, x3
or x1, x5, x1
jal x5, L1
addi x3, x0, 111
L1:
slt x1, x2, x3
sub x5, x5, x1
add x1, x2, x4
sw x2, 24(x0)
sw x4, 28(x0)
ori x1, x3, -9
add x5, x4, x3
and x4, x5, x6
lw x5, 24(x0)
slt x2, x1, x4
beq x2, x4, L2
addi x1, x6, 8
L2:
add x1, x5, x4
sub x5, x6, x1
sw x2, 16(x0)
lw x3, 28(x0)
sw x1, 4(x0)
slti x5, x3, -59
ori x2, x5, -44
slt x6, x3, x2
lw x2, 24(x0)
lw x5, 4(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
