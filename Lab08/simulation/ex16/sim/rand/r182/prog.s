addi x1, x0, 7
addi x2, x0, -5
addi x3, x0, -21
addi x4, x0, -21
addi x5, x0, -10
addi x6, x0, -6
sw x3, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x3, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x5, 24(x0)
sw x4, 28(x0)
lw x3, 12(x0)
add x1, x6, x6
slt x6, x6, x2
sub x6, x1, x6
ori x6, x2, -22
or x4, x2, x2
or x4, x4, x2
ori x4, x3, -16
beq x4, x6, L0
L0:
andi x4, x4, -41
and x4, x2, x1
lw x5, 0(x0)
slt x1, x3, x5
sub x5, x1, x6
slt x2, x6, x3
addi x1, x3, 33
sw x3, 8(x0)
lw x5, 12(x0)
lw x1, 16(x0)
addi x6, x1, 25
slt x3, x1, x1
ori x6, x3, -54
lw x3, 12(x0)
add x1, x5, x1
addi x2, x1, -44
andi x3, x5, -64
slt x4, x2, x3
sub x3, x6, x1
andi x6, x1, 0
slt x1, x3, x5
slti x2, x6, -44
or x5, x5, x4
slti x5, x3, 7
slt x2, x1, x6
jal x6, L1
addi x6, x0, 111
L1:
sub x4, x1, x1
slti x4, x6, -56
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
