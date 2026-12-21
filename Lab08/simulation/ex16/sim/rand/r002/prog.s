addi x1, x0, -43
addi x2, x0, -39
addi x3, x0, -40
addi x4, x0, -4
addi x5, x0, -29
addi x6, x0, 44
sw x6, 0(x0)
sw x3, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x2, 16(x0)
sw x5, 20(x0)
sw x1, 24(x0)
sw x5, 28(x0)
lw x4, 20(x0)
addi x4, x5, -57
slt x3, x4, x4
add x2, x2, x2
slt x2, x2, x5
sub x5, x6, x5
jal x5, L0
addi x3, x0, 111
L0:
sw x4, 8(x0)
jal x4, L1
addi x6, x0, 111
L1:
ori x4, x3, 52
beq x3, x5, L2
addi x5, x6, 5
addi x4, x6, -2
L2:
beq x2, x5, L3
addi x4, x3, 0
L3:
jal x5, L4
addi x5, x0, 111
L4:
lw x5, 12(x0)
addi x3, x6, 23
lw x2, 0(x0)
andi x1, x3, -37
sw x2, 12(x0)
beq x4, x6, L5
L5:
add x3, x2, x2
add x1, x1, x1
sub x2, x2, x6
addi x1, x4, -1
slt x1, x1, x3
lw x6, 20(x0)
addi x3, x4, 3
sw x2, 28(x0)
jal x3, L6
addi x1, x0, 111
L6:
or x2, x5, x5
ori x3, x2, 3
lw x4, 8(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
