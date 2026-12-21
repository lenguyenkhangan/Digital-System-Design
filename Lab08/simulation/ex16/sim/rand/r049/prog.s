addi x1, x0, -42
addi x2, x0, -6
addi x3, x0, 2
addi x4, x0, -36
addi x5, x0, -9
addi x6, x0, 46
sw x5, 0(x0)
sw x5, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x1, 16(x0)
sw x6, 20(x0)
sw x3, 24(x0)
sw x2, 28(x0)
andi x1, x6, 9
andi x4, x1, -40
ori x4, x3, 38
jal x6, L0
addi x4, x0, 111
L0:
lw x5, 4(x0)
ori x5, x5, -30
slti x2, x3, 61
lw x4, 0(x0)
addi x2, x1, 13
add x6, x6, x3
andi x3, x1, 45
or x4, x2, x3
or x1, x1, x6
addi x4, x6, -5
add x3, x5, x5
lw x3, 4(x0)
add x3, x5, x4
slt x3, x6, x6
lw x4, 28(x0)
beq x2, x6, L1
addi x4, x5, -9
addi x3, x5, -6
L1:
slt x5, x3, x4
addi x5, x6, -7
and x1, x4, x4
jal x6, L2
addi x6, x0, 111
L2:
sw x4, 12(x0)
sw x5, 8(x0)
sub x2, x3, x5
sw x3, 20(x0)
beq x1, x4, L3
L3:
lw x1, 24(x0)
jal x3, L4
addi x2, x0, 111
L4:
addi x6, x3, 13
lw x2, 20(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
