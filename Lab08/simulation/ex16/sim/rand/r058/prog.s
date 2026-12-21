addi x1, x0, 24
addi x2, x0, -25
addi x3, x0, -24
addi x4, x0, 44
addi x5, x0, 32
addi x6, x0, -25
sw x1, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x4, 28(x0)
sw x5, 4(x0)
or x2, x4, x1
addi x4, x6, -39
sw x1, 8(x0)
beq x2, x5, L0
addi x6, x2, -7
addi x2, x2, 5
L0:
add x2, x6, x2
add x3, x6, x6
ori x6, x5, 38
sub x3, x2, x4
lw x4, 4(x0)
and x1, x4, x6
or x4, x4, x3
add x6, x1, x2
addi x1, x3, -12
addi x1, x1, 7
lw x6, 20(x0)
andi x3, x1, -12
lw x6, 4(x0)
lw x4, 12(x0)
sw x5, 0(x0)
add x4, x3, x4
lw x3, 24(x0)
lw x6, 24(x0)
sub x1, x5, x6
sw x1, 8(x0)
beq x6, x1, L1
L1:
jal x4, L2
addi x6, x0, 111
L2:
or x5, x4, x1
addi x1, x2, 14
add x1, x4, x5
sw x4, 16(x0)
sw x2, 12(x0)
or x1, x2, x3
andi x2, x6, 48
sw x3, 4(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
