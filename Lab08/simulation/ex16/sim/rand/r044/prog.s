addi x1, x0, 2
addi x2, x0, 16
addi x3, x0, 19
addi x4, x0, 39
addi x5, x0, -36
addi x6, x0, -28
sw x4, 0(x0)
sw x2, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
or x5, x6, x3
ori x6, x6, -46
add x3, x5, x2
ori x5, x1, -37
beq x1, x3, L0
addi x1, x4, 6
L0:
beq x2, x3, L1
addi x2, x1, -8
addi x6, x6, 4
L1:
lw x6, 20(x0)
slt x4, x6, x4
sw x4, 28(x0)
jal x5, L2
addi x6, x0, 111
L2:
add x2, x1, x2
ori x5, x6, 27
ori x4, x1, -36
sw x1, 24(x0)
sw x4, 4(x0)
slt x6, x6, x1
lw x6, 4(x0)
slt x3, x2, x6
lw x2, 28(x0)
jal x0, L3
addi x5, x0, 111
L3:
or x4, x1, x3
or x4, x3, x5
sub x3, x2, x2
and x4, x4, x6
beq x3, x5, L4
L4:
sub x5, x5, x3
add x2, x5, x4
slti x4, x6, 0
add x5, x3, x5
add x3, x4, x2
or x4, x6, x6
slt x6, x6, x6
andi x2, x2, -63
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
