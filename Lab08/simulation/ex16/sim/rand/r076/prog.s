addi x1, x0, -3
addi x2, x0, 9
addi x3, x0, -1
addi x4, x0, -25
addi x5, x0, -12
addi x6, x0, -44
sw x4, 0(x0)
sw x2, 4(x0)
sw x3, 8(x0)
sw x3, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x1, 28(x0)
slt x3, x2, x3
slt x6, x4, x5
sw x2, 20(x0)
slti x1, x1, -26
and x6, x6, x1
lw x1, 4(x0)
sub x2, x4, x4
jal x5, L0
addi x4, x0, 111
L0:
or x1, x5, x6
and x2, x4, x5
andi x2, x5, -59
add x1, x5, x5
slti x1, x5, 32
add x1, x6, x2
jal x6, L1
addi x2, x0, 111
L1:
and x6, x6, x5
addi x5, x1, -51
add x6, x3, x1
sw x1, 20(x0)
ori x4, x4, 31
beq x3, x4, L2
addi x5, x1, -2
addi x3, x1, -2
L2:
ori x4, x3, -24
beq x6, x4, L3
addi x1, x2, 8
addi x6, x6, 6
L3:
andi x4, x5, -39
slti x6, x6, -40
slt x2, x3, x2
ori x6, x5, 50
lw x5, 4(x0)
lw x4, 28(x0)
sw x6, 12(x0)
add x1, x1, x4
slti x3, x5, -44
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
