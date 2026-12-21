addi x1, x0, -36
addi x2, x0, 21
addi x3, x0, 9
addi x4, x0, 32
addi x5, x0, -20
addi x6, x0, 46
sw x3, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x4, 24(x0)
sw x2, 28(x0)
andi x3, x4, 34
addi x1, x6, 3
slt x6, x1, x1
ori x5, x3, -37
add x2, x2, x6
lw x4, 20(x0)
jal x6, L0
addi x3, x0, 111
L0:
lw x5, 0(x0)
slt x2, x4, x2
andi x3, x6, 32
slt x1, x3, x5
slti x3, x5, 61
addi x3, x4, 60
sw x5, 16(x0)
beq x4, x1, L1
addi x6, x2, 1
addi x1, x6, 6
L1:
add x1, x3, x6
add x2, x6, x4
slt x4, x2, x6
add x2, x6, x6
lw x1, 24(x0)
and x4, x2, x2
sw x4, 16(x0)
addi x2, x2, -47
andi x2, x2, 31
lw x6, 20(x0)
slti x6, x2, -27
lw x3, 16(x0)
sw x3, 4(x0)
add x2, x5, x3
ori x3, x1, -39
sub x3, x3, x4
jal x6, L2
addi x4, x0, 111
L2:
addi x5, x5, 5
lw x4, 16(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
