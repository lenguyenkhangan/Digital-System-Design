addi x1, x0, 29
addi x2, x0, -18
addi x3, x0, 44
addi x4, x0, -5
addi x5, x0, 38
addi x6, x0, 44
sw x6, 0(x0)
sw x5, 4(x0)
sw x1, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x2, 28(x0)
slt x4, x2, x4
sub x2, x1, x6
addi x2, x4, -29
lw x4, 0(x0)
jal x2, L0
addi x2, x0, 111
L0:
sub x2, x5, x6
and x6, x2, x4
and x4, x2, x2
add x3, x5, x5
ori x6, x3, 26
sw x3, 8(x0)
ori x6, x2, -59
beq x4, x1, L1
addi x4, x3, 3
addi x5, x1, 5
L1:
add x2, x5, x2
sw x5, 20(x0)
beq x4, x1, L2
addi x6, x3, 0
addi x1, x4, -7
L2:
sub x5, x5, x3
and x6, x5, x1
lw x3, 8(x0)
lw x3, 0(x0)
add x5, x5, x4
or x5, x3, x3
lw x2, 0(x0)
sw x2, 8(x0)
lw x4, 24(x0)
sub x1, x4, x3
slti x5, x2, 60
lw x3, 16(x0)
andi x2, x1, 63
beq x1, x4, L3
addi x5, x5, 7
L3:
add x3, x6, x5
sw x6, 16(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
