addi x1, x0, 12
addi x2, x0, 3
addi x3, x0, 44
addi x4, x0, -19
addi x5, x0, 48
addi x6, x0, -5
sw x2, 0(x0)
sw x2, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x6, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x4, 28(x0)
sub x2, x1, x2
or x1, x5, x4
sw x6, 20(x0)
slt x3, x1, x6
add x4, x2, x3
or x1, x1, x2
slt x2, x3, x4
sw x5, 12(x0)
addi x1, x6, 57
lw x3, 8(x0)
sw x1, 24(x0)
slt x4, x1, x3
add x6, x6, x6
lw x3, 24(x0)
beq x3, x2, L0
addi x5, x1, 8
addi x3, x1, 5
L0:
sw x2, 16(x0)
andi x5, x6, -31
and x6, x1, x2
ori x3, x2, -17
slt x2, x1, x4
andi x1, x2, 21
lw x2, 24(x0)
slti x3, x2, 28
addi x1, x3, -18
or x3, x2, x6
ori x1, x5, 33
and x3, x2, x1
add x6, x5, x4
beq x1, x6, L1
addi x1, x2, 7
L1:
add x3, x2, x6
and x5, x3, x1
lw x6, 8(x0)
lw x5, 12(x0)
add x4, x5, x4
addi x3, x2, 10
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
