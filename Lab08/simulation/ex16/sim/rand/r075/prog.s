addi x1, x0, 7
addi x2, x0, 24
addi x3, x0, 5
addi x4, x0, 8
addi x5, x0, -45
addi x6, x0, 43
sw x5, 0(x0)
sw x6, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x3, 28(x0)
and x6, x3, x1
slt x6, x6, x3
lw x3, 24(x0)
jal x6, L0
addi x2, x0, 111
L0:
slt x2, x3, x4
slt x4, x1, x3
lw x1, 20(x0)
and x1, x4, x1
or x6, x1, x6
sub x5, x6, x2
add x6, x6, x1
jal x1, L1
addi x5, x0, 111
L1:
add x5, x5, x4
jal x2, L2
addi x3, x0, 111
L2:
or x4, x4, x6
lw x4, 28(x0)
sw x3, 24(x0)
or x1, x5, x5
sw x4, 4(x0)
sw x5, 0(x0)
sub x5, x5, x3
sub x2, x2, x5
jal x6, L3
addi x4, x0, 111
L3:
lw x1, 4(x0)
and x2, x3, x2
slti x4, x5, -27
andi x1, x3, -61
beq x6, x5, L4
addi x4, x3, 6
addi x2, x3, -5
L4:
lw x6, 28(x0)
lw x6, 16(x0)
sub x2, x1, x4
sw x5, 0(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
