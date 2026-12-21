addi x1, x0, 33
addi x2, x0, 14
addi x3, x0, 41
addi x4, x0, 33
addi x5, x0, 41
addi x6, x0, -47
sw x2, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x3, 24(x0)
sw x6, 28(x0)
beq x3, x5, L0
L0:
jal x3, L1
addi x6, x0, 111
L1:
beq x4, x1, L2
addi x6, x5, 6
addi x5, x5, -1
L2:
or x6, x5, x4
lw x4, 16(x0)
sw x5, 8(x0)
or x6, x6, x6
lw x2, 20(x0)
jal x4, L3
addi x5, x0, 111
L3:
slti x1, x4, 18
sw x6, 24(x0)
add x2, x6, x4
lw x2, 28(x0)
or x6, x4, x6
slt x4, x4, x5
or x2, x1, x1
slt x5, x2, x2
beq x6, x6, L4
L4:
and x5, x3, x4
lw x3, 28(x0)
sw x1, 4(x0)
slt x1, x6, x5
jal x5, L5
addi x4, x0, 111
L5:
add x3, x6, x2
slt x4, x3, x2
sw x1, 20(x0)
add x3, x5, x6
add x2, x6, x2
sub x3, x6, x6
beq x5, x1, L6
L6:
lw x1, 8(x0)
beq x2, x5, L7
addi x4, x6, -6
L7:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
