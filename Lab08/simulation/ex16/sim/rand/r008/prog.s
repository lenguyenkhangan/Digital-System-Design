addi x1, x0, -21
addi x2, x0, -3
addi x3, x0, -2
addi x4, x0, -34
addi x5, x0, -26
addi x6, x0, 40
sw x1, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x5, 16(x0)
sw x2, 20(x0)
sw x4, 24(x0)
sw x6, 28(x0)
or x4, x4, x4
andi x4, x1, -59
lw x5, 24(x0)
lw x6, 4(x0)
add x4, x1, x6
slt x6, x1, x4
beq x2, x5, L0
L0:
andi x1, x4, -27
beq x4, x6, L1
addi x4, x3, 8
addi x3, x4, -5
L1:
and x5, x1, x5
lw x6, 12(x0)
slt x3, x5, x3
lw x5, 12(x0)
sub x1, x3, x3
and x4, x3, x4
sw x6, 24(x0)
sub x6, x1, x2
sub x1, x4, x3
slti x2, x2, 40
addi x5, x1, -56
and x1, x5, x5
sub x5, x4, x6
jal x2, L2
addi x3, x0, 111
L2:
and x5, x1, x6
or x3, x1, x6
sub x5, x1, x5
add x4, x4, x1
sub x2, x4, x4
or x1, x5, x6
lw x6, 4(x0)
lw x4, 20(x0)
slti x1, x2, -36
slt x6, x1, x6
lw x1, 24(x0)
andi x6, x5, -6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
