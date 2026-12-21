addi x1, x0, 45
addi x2, x0, -36
addi x3, x0, 16
addi x4, x0, -3
addi x5, x0, -2
addi x6, x0, -27
sw x2, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x5, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
add x5, x6, x4
sw x5, 20(x0)
slt x5, x2, x4
jal x1, L0
addi x2, x0, 111
L0:
or x2, x2, x4
sw x3, 16(x0)
slti x6, x4, -45
addi x5, x2, -63
sub x4, x4, x1
jal x5, L1
addi x1, x0, 111
L1:
slt x2, x5, x6
sub x2, x5, x1
add x4, x5, x2
and x5, x5, x3
addi x6, x2, -1
or x6, x5, x1
add x1, x4, x6
ori x2, x4, -59
ori x4, x4, 18
and x1, x2, x2
jal x0, L2
addi x2, x0, 111
L2:
add x4, x6, x2
jal x4, L3
addi x1, x0, 111
L3:
beq x6, x5, L4
addi x1, x4, 5
addi x4, x6, 8
L4:
beq x5, x3, L5
addi x1, x5, -9
L5:
lw x1, 0(x0)
sw x3, 12(x0)
sub x4, x3, x3
lw x5, 8(x0)
slt x6, x1, x6
beq x5, x5, L6
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
