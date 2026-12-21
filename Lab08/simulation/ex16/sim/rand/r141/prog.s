addi x1, x0, 16
addi x2, x0, 49
addi x3, x0, -47
addi x4, x0, 24
addi x5, x0, 50
addi x6, x0, 10
sw x2, 0(x0)
sw x5, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x1, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
and x3, x4, x2
andi x5, x6, -24
lw x3, 16(x0)
ori x4, x3, 42
slt x2, x3, x1
slti x5, x6, -60
slt x3, x1, x3
lw x5, 24(x0)
or x5, x4, x6
addi x3, x1, 23
slt x1, x3, x6
lw x1, 20(x0)
add x1, x6, x1
slti x1, x4, -18
sub x6, x2, x3
jal x0, L0
addi x5, x0, 111
L0:
sw x3, 16(x0)
beq x3, x2, L1
addi x2, x6, 0
L1:
sw x5, 8(x0)
add x3, x5, x3
andi x6, x2, 39
addi x3, x1, 32
and x5, x1, x3
or x4, x3, x3
beq x1, x4, L2
addi x4, x6, 8
L2:
sw x1, 8(x0)
andi x1, x3, -49
ori x6, x3, -42
slt x3, x6, x6
ori x2, x4, 42
or x2, x1, x3
add x5, x5, x4
and x2, x2, x6
jal x2, L3
addi x6, x0, 111
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
