addi x1, x0, -19
addi x2, x0, 14
addi x3, x0, 20
addi x4, x0, -30
addi x5, x0, -19
addi x6, x0, -21
sw x5, 0(x0)
sw x3, 4(x0)
sw x4, 8(x0)
sw x5, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x5, 28(x0)
ori x3, x5, 35
jal x0, L0
addi x1, x0, 111
L0:
sub x3, x1, x4
sub x3, x3, x4
sw x2, 28(x0)
slt x1, x1, x6
or x5, x4, x1
beq x3, x1, L1
addi x5, x2, 9
L1:
slt x4, x4, x1
sw x4, 0(x0)
jal x1, L2
addi x5, x0, 111
L2:
sw x4, 0(x0)
slt x5, x1, x5
slti x3, x2, 59
or x5, x1, x3
sub x6, x5, x4
slti x6, x3, -27
ori x4, x2, 54
beq x1, x6, L3
addi x2, x6, 4
addi x6, x1, 8
L3:
slti x3, x5, 50
ori x1, x6, -29
sw x6, 24(x0)
and x4, x5, x6
ori x4, x5, 58
lw x1, 12(x0)
sw x4, 20(x0)
sw x1, 20(x0)
sw x4, 4(x0)
andi x6, x5, 25
sw x6, 28(x0)
beq x1, x2, L4
addi x4, x2, -6
addi x5, x6, -9
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
