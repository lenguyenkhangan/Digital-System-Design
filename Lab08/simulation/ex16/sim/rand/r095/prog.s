addi x1, x0, 47
addi x2, x0, 18
addi x3, x0, 15
addi x4, x0, 44
addi x5, x0, 19
addi x6, x0, 50
sw x2, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x2, 12(x0)
sw x1, 16(x0)
sw x5, 20(x0)
sw x1, 24(x0)
sw x6, 28(x0)
slt x2, x1, x5
lw x6, 20(x0)
sub x4, x3, x2
slt x3, x5, x2
sub x3, x5, x6
or x1, x6, x3
slt x1, x3, x6
andi x3, x3, 46
lw x4, 4(x0)
slti x1, x2, -5
andi x6, x6, 36
lw x6, 4(x0)
ori x4, x2, 11
sub x5, x2, x3
slt x1, x2, x5
add x1, x2, x4
or x3, x2, x6
and x5, x1, x5
lw x5, 16(x0)
addi x4, x6, 50
lw x4, 20(x0)
sub x3, x1, x3
andi x3, x1, 2
or x1, x6, x6
lw x4, 28(x0)
sw x2, 4(x0)
add x4, x5, x2
beq x5, x1, L0
L0:
and x4, x5, x4
ori x6, x6, -51
lw x4, 28(x0)
ori x1, x6, -59
or x1, x4, x6
sub x3, x3, x2
slti x5, x5, -43
andi x4, x6, -36
lw x6, 16(x0)
sw x6, 12(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
