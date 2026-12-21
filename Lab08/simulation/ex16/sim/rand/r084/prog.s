addi x1, x0, 43
addi x2, x0, -14
addi x3, x0, 49
addi x4, x0, -46
addi x5, x0, 12
addi x6, x0, -50
sw x5, 0(x0)
sw x6, 4(x0)
sw x3, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x5, 24(x0)
sw x6, 28(x0)
and x2, x5, x6
andi x4, x6, -32
lw x4, 0(x0)
and x4, x5, x6
slti x1, x2, -30
add x1, x3, x1
andi x4, x5, 59
sub x5, x6, x6
beq x5, x2, L0
L0:
and x3, x3, x5
slt x4, x4, x2
beq x1, x1, L1
L1:
addi x2, x5, -27
ori x6, x4, 26
jal x1, L2
addi x1, x0, 111
L2:
sw x3, 16(x0)
slti x5, x2, 5
sw x3, 16(x0)
beq x4, x1, L3
addi x1, x2, -2
L3:
sub x4, x2, x4
addi x3, x1, -19
sub x2, x3, x4
slt x1, x6, x1
beq x4, x3, L4
L4:
lw x3, 28(x0)
ori x3, x6, -39
jal x3, L5
addi x5, x0, 111
L5:
lw x5, 0(x0)
ori x3, x4, -35
sub x2, x3, x3
slti x4, x4, 16
ori x3, x6, 59
beq x6, x6, L6
addi x5, x3, -8
addi x1, x1, -7
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
