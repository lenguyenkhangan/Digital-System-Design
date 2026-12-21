addi x1, x0, 6
addi x2, x0, -20
addi x3, x0, -44
addi x4, x0, 42
addi x5, x0, 23
addi x6, x0, 38
sw x6, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x3, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
sw x3, 8(x0)
beq x3, x2, L0
addi x5, x4, 5
L0:
jal x4, L1
addi x3, x0, 111
L1:
lw x4, 0(x0)
sub x3, x2, x1
or x5, x6, x4
lw x3, 4(x0)
sw x4, 16(x0)
slt x2, x3, x2
slti x6, x5, -10
or x2, x5, x5
slt x1, x3, x6
addi x1, x1, -21
lw x2, 24(x0)
andi x5, x6, -36
ori x2, x4, -54
lw x6, 12(x0)
sw x3, 8(x0)
sw x3, 0(x0)
add x1, x3, x3
slti x1, x6, -30
andi x2, x5, 0
and x5, x3, x6
lw x5, 28(x0)
or x4, x4, x1
sw x6, 20(x0)
and x5, x3, x3
lw x2, 0(x0)
lw x4, 12(x0)
slt x5, x4, x5
lw x1, 12(x0)
lw x6, 24(x0)
sub x2, x4, x2
and x4, x2, x3
ori x6, x3, 52
and x6, x2, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
