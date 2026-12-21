addi x1, x0, 41
addi x2, x0, 8
addi x3, x0, 42
addi x4, x0, 39
addi x5, x0, 44
addi x6, x0, -23
sw x6, 0(x0)
sw x1, 4(x0)
sw x5, 8(x0)
sw x6, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x4, 28(x0)
beq x1, x4, L0
L0:
sub x5, x1, x1
jal x5, L1
addi x3, x0, 111
L1:
or x4, x6, x5
sub x6, x5, x5
slt x2, x5, x2
andi x3, x6, 53
addi x6, x5, 59
sw x5, 16(x0)
beq x3, x1, L2
addi x6, x1, 0
addi x4, x6, -6
L2:
jal x4, L3
addi x3, x0, 111
L3:
or x4, x5, x5
add x6, x4, x3
and x1, x3, x6
beq x2, x5, L4
L4:
lw x2, 4(x0)
lw x4, 28(x0)
add x5, x2, x6
slt x6, x6, x2
sub x4, x3, x4
add x3, x5, x5
lw x6, 28(x0)
add x3, x6, x6
sw x6, 8(x0)
ori x3, x3, 42
slt x5, x1, x4
slti x4, x2, 49
beq x5, x5, L5
addi x5, x1, -6
addi x4, x1, 1
L5:
or x5, x4, x6
beq x6, x1, L6
addi x5, x6, 8
addi x5, x1, -8
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
