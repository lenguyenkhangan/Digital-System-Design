addi x1, x0, 42
addi x2, x0, 37
addi x3, x0, 50
addi x4, x0, 48
addi x5, x0, -31
addi x6, x0, -17
sw x6, 0(x0)
sw x6, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x5, 16(x0)
sw x2, 20(x0)
sw x1, 24(x0)
sw x4, 28(x0)
ori x1, x1, 57
jal x2, L0
addi x3, x0, 111
L0:
lw x6, 24(x0)
add x5, x4, x4
add x2, x1, x2
and x3, x6, x3
lw x2, 0(x0)
sub x2, x2, x5
and x6, x5, x3
or x6, x3, x5
beq x3, x5, L1
addi x2, x2, 3
L1:
beq x6, x2, L2
addi x4, x3, -2
addi x1, x5, -8
L2:
addi x4, x2, -35
sw x6, 20(x0)
lw x4, 0(x0)
sw x4, 20(x0)
add x5, x6, x1
and x6, x1, x6
lw x1, 0(x0)
sub x6, x6, x5
beq x4, x3, L3
L3:
sub x2, x2, x2
sub x2, x5, x4
lw x4, 8(x0)
add x6, x3, x4
beq x2, x3, L4
addi x3, x2, -6
addi x1, x3, -8
L4:
beq x6, x3, L5
addi x4, x1, -7
L5:
addi x2, x1, 23
lw x2, 4(x0)
sub x1, x2, x6
lw x4, 4(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
