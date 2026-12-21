addi x1, x0, 19
addi x2, x0, -13
addi x3, x0, 28
addi x4, x0, -47
addi x5, x0, 29
addi x6, x0, 33
sw x2, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x1, 28(x0)
addi x5, x2, -24
beq x5, x4, L0
addi x3, x5, -7
addi x4, x1, -2
L0:
sw x4, 4(x0)
lw x6, 28(x0)
beq x3, x3, L1
addi x5, x1, -5
L1:
or x3, x1, x1
beq x3, x2, L2
addi x6, x2, 6
addi x6, x3, 7
L2:
ori x6, x3, -47
or x6, x1, x4
and x4, x3, x5
beq x2, x6, L3
L3:
sw x4, 12(x0)
beq x3, x4, L4
addi x5, x3, 7
addi x4, x6, 3
L4:
and x6, x6, x4
and x2, x6, x2
andi x3, x1, -34
sw x5, 16(x0)
sw x5, 0(x0)
lw x6, 28(x0)
lw x3, 8(x0)
and x4, x5, x1
sw x5, 28(x0)
sub x4, x1, x4
sw x1, 20(x0)
add x4, x4, x6
sub x4, x5, x6
add x3, x4, x4
add x4, x6, x1
slt x2, x2, x6
sub x6, x6, x5
sw x5, 16(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
