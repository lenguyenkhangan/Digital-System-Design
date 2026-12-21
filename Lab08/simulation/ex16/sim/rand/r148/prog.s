addi x1, x0, 1
addi x2, x0, 39
addi x3, x0, 31
addi x4, x0, -46
addi x5, x0, 36
addi x6, x0, 1
sw x3, 0(x0)
sw x3, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x2, 16(x0)
sw x4, 20(x0)
sw x6, 24(x0)
sw x1, 28(x0)
jal x6, L0
addi x2, x0, 111
L0:
slti x4, x5, 22
sw x3, 0(x0)
jal x2, L1
addi x5, x0, 111
L1:
or x3, x2, x4
lw x6, 8(x0)
add x3, x5, x3
lw x5, 0(x0)
lw x6, 28(x0)
and x4, x2, x4
sw x5, 16(x0)
add x6, x1, x6
slti x5, x5, -15
or x4, x3, x3
ori x1, x3, 44
addi x1, x4, 13
and x1, x1, x1
sw x2, 16(x0)
slt x1, x6, x3
lw x2, 8(x0)
jal x0, L2
addi x5, x0, 111
L2:
andi x1, x3, 44
sub x1, x1, x5
ori x3, x1, -23
sw x5, 28(x0)
sw x4, 28(x0)
beq x2, x1, L3
addi x3, x2, -6
addi x2, x3, 6
L3:
jal x6, L4
addi x4, x0, 111
L4:
jal x0, L5
addi x2, x0, 111
L5:
andi x2, x3, -11
or x4, x3, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
