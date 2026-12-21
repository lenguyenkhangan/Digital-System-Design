addi x1, x0, -45
addi x2, x0, -3
addi x3, x0, 25
addi x4, x0, 27
addi x5, x0, -48
addi x6, x0, -22
sw x5, 0(x0)
sw x3, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
beq x5, x5, L0
addi x4, x4, -6
L0:
lw x6, 28(x0)
andi x6, x5, -29
slt x2, x5, x4
sw x3, 12(x0)
sub x3, x4, x6
slti x1, x6, -59
beq x5, x3, L1
addi x5, x1, 5
L1:
ori x1, x3, 25
and x6, x5, x6
add x6, x2, x2
lw x4, 8(x0)
sub x6, x4, x2
addi x1, x6, 5
sub x6, x2, x5
lw x1, 8(x0)
slt x2, x6, x4
beq x4, x2, L2
addi x5, x4, -4
addi x5, x4, 7
L2:
sw x4, 8(x0)
lw x1, 0(x0)
beq x1, x1, L3
addi x6, x6, -1
addi x6, x5, -3
L3:
or x3, x4, x4
ori x2, x4, 30
lw x2, 0(x0)
jal x1, L4
addi x4, x0, 111
L4:
and x4, x1, x1
lw x1, 4(x0)
lw x6, 28(x0)
lw x1, 20(x0)
sw x2, 24(x0)
sub x5, x1, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
