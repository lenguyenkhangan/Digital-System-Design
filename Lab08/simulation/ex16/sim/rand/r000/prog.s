addi x1, x0, -1
addi x2, x0, 47
addi x3, x0, 3
addi x4, x0, -45
addi x5, x0, -17
addi x6, x0, 15
sw x4, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x5, 28(x0)
and x2, x1, x5
jal x2, L0
addi x3, x0, 111
L0:
or x1, x6, x3
andi x3, x4, 58
addi x5, x3, -41
lw x4, 0(x0)
lw x3, 20(x0)
lw x1, 12(x0)
add x2, x5, x4
add x3, x5, x4
slt x3, x6, x1
slt x5, x2, x5
slti x4, x1, 17
andi x3, x2, -56
lw x6, 4(x0)
add x2, x2, x1
beq x6, x4, L1
addi x5, x3, 7
addi x2, x2, 9
L1:
sw x3, 28(x0)
addi x6, x6, 19
lw x4, 20(x0)
sw x6, 16(x0)
and x2, x3, x2
andi x1, x1, -53
sw x5, 4(x0)
slt x6, x2, x5
add x1, x3, x1
lw x2, 4(x0)
addi x6, x1, 44
lw x3, 4(x0)
lw x3, 0(x0)
slti x1, x5, -13
sub x6, x4, x5
lw x2, 8(x0)
sw x3, 4(x0)
addi x4, x6, 56
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
