addi x1, x0, -28
addi x2, x0, 30
addi x3, x0, 27
addi x4, x0, 2
addi x5, x0, 4
addi x6, x0, -49
sw x3, 0(x0)
sw x1, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x6, 28(x0)
sw x1, 28(x0)
sw x4, 4(x0)
sub x2, x3, x5
slti x5, x2, 6
or x2, x2, x6
beq x3, x4, L0
addi x6, x2, 0
L0:
lw x5, 4(x0)
and x5, x1, x4
or x6, x6, x5
jal x2, L1
addi x5, x0, 111
L1:
jal x3, L2
addi x1, x0, 111
L2:
ori x5, x3, 23
sub x4, x5, x3
sub x1, x1, x6
andi x4, x2, -46
addi x2, x4, 60
add x4, x6, x3
andi x2, x1, 58
lw x3, 24(x0)
add x4, x2, x6
lw x4, 28(x0)
and x3, x5, x3
and x6, x2, x4
and x3, x3, x1
sw x1, 16(x0)
sw x3, 24(x0)
lw x4, 28(x0)
ori x6, x2, -24
slt x5, x6, x2
lw x6, 12(x0)
ori x2, x1, -26
or x5, x6, x3
slti x4, x1, -32
slt x2, x1, x1
or x3, x1, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
