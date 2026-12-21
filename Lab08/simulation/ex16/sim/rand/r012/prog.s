addi x1, x0, 10
addi x2, x0, -16
addi x3, x0, 34
addi x4, x0, 17
addi x5, x0, 35
addi x6, x0, -6
sw x2, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x4, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x4, 28(x0)
lw x5, 0(x0)
lw x2, 8(x0)
sub x2, x1, x5
or x6, x3, x6
sw x1, 12(x0)
or x4, x4, x1
jal x5, L0
addi x2, x0, 111
L0:
jal x5, L1
addi x1, x0, 111
L1:
slti x4, x6, 58
lw x5, 4(x0)
jal x3, L2
addi x6, x0, 111
L2:
sub x3, x1, x3
slt x3, x5, x5
slt x4, x4, x1
or x6, x4, x1
sub x5, x1, x5
or x6, x3, x1
add x3, x5, x6
ori x3, x2, 52
slti x4, x2, 29
add x6, x2, x5
beq x2, x2, L3
L3:
ori x2, x5, -25
add x3, x6, x3
or x5, x5, x4
lw x3, 8(x0)
ori x5, x1, 49
lw x2, 16(x0)
sub x1, x6, x1
andi x3, x4, -13
ori x1, x5, -54
andi x5, x1, 24
jal x5, L4
addi x2, x0, 111
L4:
add x6, x2, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
