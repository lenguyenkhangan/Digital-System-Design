addi x1, x0, -48
addi x2, x0, -25
addi x3, x0, 43
addi x4, x0, 48
addi x5, x0, -21
addi x6, x0, 0
sw x3, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x1, 16(x0)
sw x2, 20(x0)
sw x1, 24(x0)
sw x2, 28(x0)
add x6, x3, x3
beq x3, x4, L0
addi x5, x2, 0
L0:
andi x4, x4, 2
jal x1, L1
addi x5, x0, 111
L1:
sw x3, 24(x0)
slt x1, x3, x5
or x1, x1, x6
sw x6, 8(x0)
beq x2, x5, L2
L2:
or x4, x1, x2
add x5, x4, x1
sub x1, x2, x6
or x4, x5, x5
lw x5, 12(x0)
lw x3, 0(x0)
beq x4, x5, L3
addi x5, x6, -9
addi x5, x1, -1
L3:
beq x4, x4, L4
L4:
add x5, x2, x5
sw x3, 4(x0)
addi x2, x6, 42
lw x2, 20(x0)
andi x2, x1, -6
beq x6, x1, L5
addi x2, x6, -8
addi x4, x5, -2
L5:
slti x2, x4, -62
or x3, x5, x1
add x1, x1, x4
slt x2, x4, x5
ori x1, x5, -54
sw x1, 8(x0)
ori x4, x1, 52
or x2, x2, x2
sw x6, 0(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
