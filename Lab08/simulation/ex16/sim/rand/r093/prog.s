addi x1, x0, 13
addi x2, x0, 22
addi x3, x0, 42
addi x4, x0, -5
addi x5, x0, -36
addi x6, x0, -39
sw x3, 0(x0)
sw x2, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x1, 16(x0)
sw x2, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
lw x1, 20(x0)
sub x1, x6, x1
sw x2, 16(x0)
addi x3, x2, -48
add x5, x1, x1
beq x1, x2, L0
addi x2, x5, 3
addi x2, x3, 5
L0:
sw x4, 24(x0)
beq x6, x5, L1
L1:
lw x6, 16(x0)
lw x3, 0(x0)
add x1, x4, x5
add x6, x5, x4
and x4, x2, x5
sw x2, 16(x0)
lw x1, 8(x0)
lw x1, 12(x0)
ori x5, x3, -20
slti x3, x5, 8
or x3, x1, x6
ori x1, x2, 58
add x5, x5, x3
add x6, x5, x5
add x5, x1, x3
or x4, x5, x1
beq x4, x2, L2
L2:
jal x6, L3
addi x5, x0, 111
L3:
or x4, x1, x4
beq x6, x4, L4
addi x2, x4, 5
L4:
lw x4, 24(x0)
add x4, x2, x5
lw x3, 4(x0)
andi x5, x3, -19
slt x3, x2, x3
and x4, x2, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
