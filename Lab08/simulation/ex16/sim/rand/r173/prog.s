addi x1, x0, -9
addi x2, x0, 12
addi x3, x0, 35
addi x4, x0, 49
addi x5, x0, 42
addi x6, x0, 15
sw x5, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
lw x2, 8(x0)
andi x6, x6, -45
andi x6, x1, 16
add x4, x2, x3
slt x4, x5, x1
lw x4, 8(x0)
and x6, x5, x2
ori x5, x3, 10
or x2, x6, x4
and x4, x1, x5
lw x6, 24(x0)
jal x5, L0
addi x3, x0, 111
L0:
beq x6, x4, L1
addi x5, x3, -7
L1:
sw x2, 16(x0)
jal x5, L2
addi x5, x0, 111
L2:
lw x2, 0(x0)
addi x5, x1, -45
lw x6, 4(x0)
add x5, x3, x1
or x2, x2, x6
sw x2, 8(x0)
add x3, x4, x3
lw x1, 16(x0)
slt x1, x4, x5
slti x2, x3, 24
addi x6, x4, 62
beq x5, x1, L3
addi x5, x1, 5
addi x4, x4, 6
L3:
add x3, x5, x5
sub x3, x2, x1
slt x1, x6, x5
sub x4, x1, x6
ori x1, x4, -51
addi x3, x4, -20
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
