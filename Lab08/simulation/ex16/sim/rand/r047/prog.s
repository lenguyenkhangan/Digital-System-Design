addi x1, x0, -5
addi x2, x0, -42
addi x3, x0, 5
addi x4, x0, 20
addi x5, x0, 8
addi x6, x0, 23
sw x3, 0(x0)
sw x3, 4(x0)
sw x5, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x1, 24(x0)
sw x4, 28(x0)
lw x1, 28(x0)
lw x1, 24(x0)
or x5, x5, x3
jal x6, L0
addi x6, x0, 111
L0:
sub x3, x5, x5
and x6, x1, x2
slt x5, x4, x5
sw x2, 20(x0)
slt x6, x1, x4
and x3, x2, x5
and x5, x1, x4
andi x4, x3, -35
lw x2, 16(x0)
jal x1, L1
addi x2, x0, 111
L1:
slti x1, x1, 47
slt x1, x5, x3
ori x6, x4, -59
andi x2, x3, -19
andi x2, x2, 24
addi x1, x3, -33
addi x3, x1, -29
or x5, x4, x2
addi x5, x5, -20
sw x6, 0(x0)
beq x6, x1, L2
addi x1, x1, -7
L2:
slt x5, x3, x2
beq x2, x5, L3
addi x3, x5, 9
addi x1, x5, 6
L3:
or x1, x1, x4
slt x3, x5, x4
or x5, x1, x4
sw x5, 4(x0)
sw x4, 4(x0)
sw x2, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
