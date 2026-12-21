addi x1, x0, -41
addi x2, x0, -36
addi x3, x0, 48
addi x4, x0, 2
addi x5, x0, 9
addi x6, x0, 3
sw x3, 0(x0)
sw x5, 4(x0)
sw x4, 8(x0)
sw x4, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
sub x2, x3, x1
slti x1, x6, 14
or x6, x5, x1
lw x6, 8(x0)
jal x4, L0
addi x6, x0, 111
L0:
sw x6, 24(x0)
sw x4, 0(x0)
addi x4, x3, -30
lw x2, 28(x0)
or x1, x3, x5
add x2, x5, x5
lw x6, 4(x0)
lw x1, 24(x0)
sw x2, 28(x0)
beq x3, x1, L1
addi x3, x3, 9
L1:
ori x4, x6, -55
lw x3, 12(x0)
ori x2, x5, -3
addi x4, x5, 5
andi x5, x3, -23
and x1, x4, x5
slt x1, x6, x3
sw x5, 20(x0)
andi x6, x1, -36
add x1, x1, x5
ori x3, x6, -57
beq x4, x4, L2
addi x6, x3, 0
addi x4, x3, 8
L2:
andi x2, x4, 17
lw x1, 4(x0)
or x5, x1, x5
or x5, x2, x1
lw x6, 24(x0)
or x6, x3, x4
sub x3, x3, x3
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
