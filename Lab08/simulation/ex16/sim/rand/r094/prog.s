addi x1, x0, 19
addi x2, x0, -27
addi x3, x0, -35
addi x4, x0, -15
addi x5, x0, -12
addi x6, x0, 5
sw x1, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x3, 28(x0)
jal x6, L0
addi x4, x0, 111
L0:
add x4, x3, x2
andi x6, x2, -41
lw x3, 16(x0)
beq x4, x6, L1
addi x1, x5, -9
L1:
and x2, x1, x4
or x2, x1, x2
andi x2, x4, -38
lw x6, 16(x0)
sub x6, x5, x6
slt x2, x1, x4
lw x6, 12(x0)
sub x2, x4, x6
ori x4, x2, 42
slt x6, x5, x2
lw x6, 28(x0)
sw x3, 16(x0)
andi x6, x3, -61
andi x2, x2, -32
add x4, x2, x6
addi x6, x4, -30
sw x3, 12(x0)
addi x1, x1, -50
ori x1, x5, -37
and x5, x4, x6
slti x1, x2, 8
addi x1, x5, -41
beq x2, x5, L2
L2:
or x4, x4, x3
sw x3, 12(x0)
and x6, x6, x6
andi x1, x2, 34
slt x6, x4, x5
beq x3, x3, L3
addi x2, x2, 0
addi x6, x6, 6
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
