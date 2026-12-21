addi x1, x0, -41
addi x2, x0, 50
addi x3, x0, 26
addi x4, x0, 44
addi x5, x0, -27
addi x6, x0, -6
sw x6, 0(x0)
sw x5, 4(x0)
sw x5, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x6, 28(x0)
jal x3, L0
addi x2, x0, 111
L0:
sub x6, x1, x6
ori x1, x4, -41
ori x6, x1, 4
sub x2, x3, x4
and x4, x6, x2
beq x3, x2, L1
addi x2, x1, -8
L1:
sub x1, x4, x1
slt x4, x4, x1
slti x4, x2, -44
add x3, x4, x1
sub x3, x6, x3
jal x0, L2
addi x2, x0, 111
L2:
sw x1, 0(x0)
lw x2, 20(x0)
add x6, x6, x2
slt x4, x2, x3
lw x2, 28(x0)
beq x1, x5, L3
addi x3, x6, 0
addi x4, x5, -4
L3:
beq x6, x4, L4
L4:
beq x4, x4, L5
addi x1, x3, -7
addi x2, x5, 9
L5:
andi x4, x1, 19
lw x6, 4(x0)
add x4, x1, x1
and x6, x5, x6
beq x1, x5, L6
L6:
andi x2, x6, 7
beq x6, x1, L7
addi x2, x2, -9
L7:
lw x2, 0(x0)
lw x5, 8(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
