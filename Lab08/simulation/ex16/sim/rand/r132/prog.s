addi x1, x0, 2
addi x2, x0, -31
addi x3, x0, 2
addi x4, x0, -43
addi x5, x0, -29
addi x6, x0, -45
sw x3, 0(x0)
sw x1, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x2, 16(x0)
sw x4, 20(x0)
sw x3, 24(x0)
sw x2, 28(x0)
sw x5, 24(x0)
slt x6, x4, x5
beq x5, x3, L0
addi x5, x3, -3
L0:
lw x1, 20(x0)
lw x6, 8(x0)
sub x3, x3, x3
lw x6, 4(x0)
addi x2, x5, 17
and x1, x1, x6
lw x6, 28(x0)
sw x6, 8(x0)
sw x5, 4(x0)
slti x2, x1, -17
lw x3, 4(x0)
sw x6, 12(x0)
or x4, x4, x5
or x5, x6, x4
jal x0, L1
addi x4, x0, 111
L1:
sub x3, x2, x2
beq x6, x6, L2
L2:
sw x5, 0(x0)
addi x3, x5, -40
ori x6, x6, 37
sw x6, 28(x0)
sw x1, 16(x0)
lw x3, 20(x0)
add x4, x2, x6
lw x1, 16(x0)
addi x1, x1, 9
sub x6, x5, x3
lw x6, 28(x0)
beq x1, x1, L3
L3:
add x1, x1, x2
slti x6, x3, -59
jal x4, L4
addi x3, x0, 111
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
